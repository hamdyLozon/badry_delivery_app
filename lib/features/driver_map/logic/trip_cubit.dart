import 'dart:async';
import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/firebase_real_time_helper.dart';
import 'package:badry_flutter_app/core/helper/location_permission_service.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/shared/data/repo/address_name_repo.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/location_model.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/trip_status_response.dart';
import 'package:badry_flutter_app/features/location_map/data/model/save_location_body_request.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/trainer_finish_reservation_body_request.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../data/repo/trip_repository.dart';
import 'trip_state.dart';

class TripCubit extends Cubit<TripState> {
  final TripRepository _tripRepository;
  final AddressNameRepo _addressNameRepo;

  GoogleMapController? _mapController;
  Set<Polyline> _polylines = {};
  StreamSubscription<Position>? _positionStreamSubscription;
  LocationModel? currentDriverLocation; // Store the latest driver location
  TripStatusResponse?
      _latestTripStatusResponse; // NEW: Store the latest trip status

  Set<Polyline> get polylines => _polylines;

  final TextEditingController priceController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  TripCubit(
    this._tripRepository,
    this._addressNameRepo,
  ) : super(const TripState.initial()) {
    _startGpsListener();
  }

  void checkInitialStatus() async {
    bool isEnabled = await Geolocator.isLocationServiceEnabled();
    await _getCurrentLocationState();
    emit(TripState.checkGpsStatus(isEnabled));

    if (isEnabled) {
      await Future.delayed(const Duration(seconds: 2));
      _initLocationStream();
      fetchTripStatus();
    }
  }

  void _startGpsListener() {
    Geolocator.getServiceStatusStream().listen((status) async {
      await _getCurrentLocationState();
      emit(TripState.checkGpsStatus(status == ServiceStatus.enabled));

      if (status == ServiceStatus.enabled) {
        await Future.delayed(const Duration(seconds: 2));
        fetchTripStatus();
      }
    });
  }

  // Initialize location stream for real-time updates
  void _initLocationStream() async {
    if (!await LocationPermissionService().checkAndRequest()) {
      print("Location permissions not granted. Cannot start tracking.");
      return;
    }

    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10, // Update every 10 meters
    );

    _positionStreamSubscription = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen((Position position) {
      // Update _currentDriverLocation with the latest position
      currentDriverLocation = LocationModel(
        latitude: position.latitude,
        longitude: position.longitude,
        address: currentDriverLocation!.address ??
            '', // Address can be fetched if needed, but not for map updates
      );
      // Move camera to current location
      _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(
            LatLng(position.latitude, position.longitude), 15),
      );

      // NEW: Directly update polylines based on latest trip status and current driver location
      // This avoids calling fetchTripStatus() on every location update, reducing API calls.
      _updatePolylinesOnLocationUpdate();
    });
  }

  // NEW: Helper method to update polylines when location changes
  void _updatePolylinesOnLocationUpdate() async {
    // Ensure we have the latest trip status and driver location
    if (_latestTripStatusResponse != null && currentDriverLocation != null) {
      // Clear existing polylines by creating a new set to ensure BlocBuilder detects the change
      _polylines = {};

      if (_latestTripStatusResponse!.data != null) {
        if (_latestTripStatusResponse!.data!.accepted == 0) {
          // Draw route between driver and client
          await _drawRoute(
            LatLng(currentDriverLocation!.latitude,
                currentDriverLocation!.longitude),
            LatLng(double.parse(_latestTripStatusResponse!.data!.latFrom!),
                double.parse(_latestTripStatusResponse!.data!.lonFrom!)),
            'driver_to_client_route',
          );
        } else if (_latestTripStatusResponse!.data!.accepted == 1) {
          // Draw route from current location to destination
          await _drawRoute(
            LatLng(currentDriverLocation!.latitude,
                currentDriverLocation!.longitude),
            LatLng(double.parse(_latestTripStatusResponse!.data!.latFrom!),
                double.parse(_latestTripStatusResponse!.data!.lonFrom!)),
            'driver_to_client_route',
          );
        } else if (_latestTripStatusResponse!.data!.accepted == 2) {
          await _drawRoute(
            LatLng(currentDriverLocation!.latitude,
                currentDriverLocation!.longitude),
            LatLng(double.parse(_latestTripStatusResponse!.data!.latTo!),
                double.parse(_latestTripStatusResponse!.data!.lonTo!)),
            'driver_to_destination_route',
          );
        }
      }
      // Emit state to trigger UI rebuild with updated polylines and driver location
      // This ensures the map updates immediately after polylines are drawn.
      emit(TripState.updatePolylinesOnLocationUpdate(
        tripStatusResponse: _latestTripStatusResponse,
      ));
    }
  }

  @override
  Future<void> close() {
    _positionStreamSubscription?.cancel();
    return super.close();
  }

  void setMapController(GoogleMapController controller) {
    _mapController = controller;
  }

  void fetchTripStatus() async {
    emit(const TripState.loading());
    final userData = await SharedPrefHelper.getUser();
    final response = await _tripRepository.getTripStatus(userData!.user!.id);
    response.when(
      success: (tripStatusResponse) async {
        // Store the latest trip status response
        _latestTripStatusResponse = tripStatusResponse;

        // Ensure _currentDriverLocation is initialized if not already by stream
        // This is important for the very first time or if the stream hasn't provided an update yet.
        currentDriverLocation ??= await _getCurrentLocationState();
        // Now, update polylines based on the newly fetched trip status and current driver location
        _updatePolylinesOnLocationUpdate(); // Call the new helper method
      
        // Emit the state to rebuild the UI with updated polylines and markers
        emit(TripState.loaded(
          tripStatusResponse: tripStatusResponse,
          currentDriverLocation:
              currentDriverLocation, // Use the stored driver location
        ));
      },
      failure: (apiErrorModel) {
        emit(TripState.error(apiErrorModel));
      },
    );
  }

  Future<void> _drawRoute(
      LatLng origin, LatLng destination, String polylineId) async {
    try {
      PolylinePoints polylinePoints = PolylinePoints();

      PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
        googleApiKey: ConstantString.apiKey,
        request: PolylineRequest(
          origin: PointLatLng(origin.latitude, origin.longitude),
          destination: PointLatLng(destination.latitude, destination.longitude),
          mode: TravelMode.driving,
        ),
      );

      if (result.points.isNotEmpty) {
        // Create a new Set containing all existing polylines plus the new one
        // This assignment to a new Set instance is crucial for BlocBuilder to detect a change.
        _polylines = Set<Polyline>.from(_polylines)
          ..add(Polyline(
            polylineId: PolylineId(polylineId),
            color: Colors.blue,
            width: 5,
            points: result.points
                .map((point) => LatLng(point.latitude, point.longitude))
                .toList(),
          ));
        print(
            'Polyline added: $polylineId, points: ${result.points.length}'); // Debug print
      } else {
        print(
            "No route points found. Status: ${result.status}, Error: ${result.errorMessage}");
      }
    } catch (e) {
      print("Exception occurred while drawing route: $e");
    }
  }

  // This method is now primarily for initial location if _currentDriverLocation is null
  Future<LocationModel?> _getCurrentLocationState() async {
    try {
      if (!await LocationPermissionService().checkAndRequest()) {
        return null;
      }

      final locationSettings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      );
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: locationSettings,
      );
      LocationModel locationModel = await getAddressFromLatLng(
          LatLng(position.latitude, position.longitude));
      currentDriverLocation = locationModel; // Update the stored location
      return locationModel;
    } catch (e) {
      print("Failed to get location: $e");
      return null;
    }
  }

  Future<LocationModel> getAddressFromLatLng(LatLng position) async {
    // check internet connection
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      print('❌ لا يوجد اتصال بالإنترنت');
      return LocationModel(
          latitude: position.latitude,
          longitude: position.longitude,
          address: 'لا يوجد اتصال بالإنترنت');
    }

    final result = await _addressNameRepo.getAddressFromLatLng(position);
    return result.when(
      success: (geocodingResponse) {
        print(
            'geocodingResponse.results.first.formattedAddress ${geocodingResponse.results.first.formattedAddress}');
        return LocationModel(
            latitude: position.latitude,
            longitude: position.longitude,
            address: geocodingResponse.getReadableComponents());
      },
      failure: (apiErrorModel) {
        return LocationModel(
          latitude: position.latitude,
          longitude: position.longitude,
          address: apiErrorModel.getAllErrorMessages(),
        );
      },
    );
  }

  void saveLocation(SaveLocationBodyRequest saveLocationBodyRequest) async {
    emit(const TripState.loading());

    final userData = await SharedPrefHelper.getUser();
    final response = await _tripRepository.saveLocation(
        userData!.user!.id, saveLocationBodyRequest);
    response.when(
      success: (nearestTrainersResponse) {
        FirebaseRealTimeHelper().updateDriverLocationParameter(
          userData.user!.id,
          latitude: saveLocationBodyRequest.latitude,
          longitude: saveLocationBodyRequest.longitude,
        );
        emit(
          TripState.saveLocation(nearestTrainersResponse),
        );
        fetchTripStatus();
      },
      failure: (apiErrorModel) {
        emit(TripState.error(apiErrorModel));
        fetchTripStatus();
      },
    );
  }

  void acceptTrip(int requestId, int driverId) async {
    emit(const TripState.loading());
    final response = await _tripRepository.acceptTrip(requestId, driverId);
    response.when(
      success: (data) {
        emit(TripState.acceptedTrip(data));
        fetchTripStatus();
      },
      failure: (apiErrorModel) {
        emit(TripState.error(apiErrorModel));
        fetchTripStatus();
      },
    );
  }

  void rejectTrip(int requestId) async {
    emit(const TripState.loading());
    final response = await _tripRepository.rejectTrip(requestId);
    response.when(
      success: (data) {
        emit(TripState.unacceptedTrip(data));
        fetchTripStatus();
      },
      failure: (apiErrorModel) {
        emit(TripState.error(apiErrorModel));
        fetchTripStatus();
      },
    );
  }

  void startTrip(int requestId) async {
    emit(const TripState.loading());
    final response = await _tripRepository.startTrip(requestId);
    response.when(
      success: (data) {
        emit(TripState.startTrip(data));
        fetchTripStatus();
      },
      failure: (apiErrorModel) {
        emit(TripState.error(apiErrorModel));
        fetchTripStatus();
      },
    );
  }

  Future<void> cancelTrip(int requestId) async {
    emit(const TripState.loading());
    final response = await _tripRepository.cancelTrip(requestId);
    response.when(
      success: (data) {
        fetchTripStatus();
      },
      failure: (apiErrorModel) {
        emit(TripState.error(apiErrorModel));
        fetchTripStatus();
      },
    );
  }

  Future<void> endTrip(int requestId, int price) async {
    emit(const TripState.loading());
    final response = await _tripRepository.endTrip(
        requestId, TrainerFinishReservationBodyRequest(endPrice: price));
    response.when(
      success: (data) {
        emit(TripState.endTrip(data));
        fetchTripStatus();
      },
      failure: (apiErrorModel) {
        emit(TripState.error(apiErrorModel));
        fetchTripStatus();
      },
    );
  }
}
