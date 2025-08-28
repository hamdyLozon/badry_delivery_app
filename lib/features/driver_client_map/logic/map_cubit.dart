import 'dart:async';
import 'dart:math';

import 'package:badry_flutter_app/core/helper/location_permission_service.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/networking/api_result.dart';
import 'package:badry_flutter_app/core/shared/data/repo/address_name_repo.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_drivers_body_request.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/place_autocomplete_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/driver_model.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/location_model.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/trip_status_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/repo/client_driver_location_repo.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/repo/directions_repository.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/repo/location_repository.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/repo/places_repository.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_state.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/review_body_request.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/foundation.dart';

class MapCubit extends Cubit<MapState> {
  final LocationRepository _locationRepository;
  final PlacesRepository _placesRepository;
  final DirectionsRepository _directionsRepository;
  final ClientDriverLocationRepo _clientDriverLocationRepo;
  final AddressNameRepo _addressNameRepo;

  PersistentBottomSheetController? bottomSheetController;

  GoogleMapController? _mapController;

  // Flag to indicate if the details sheet should be shown after location selection
  LocationModel? lastSelectedLocationForDetails;
  StreamSubscription<DatabaseEvent>? _driverLocationSubscription;
  Timer? _driverSimulationTimer;
  Timer? _offlineCheckTimer;

  final TextEditingController commentController = TextEditingController();
  int starsNumber = 0;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  MapCubit(
      this._locationRepository,
      this._placesRepository,
      this._directionsRepository,
      this._clientDriverLocationRepo,
      this._addressNameRepo)
      : super(const MapState.initial()) {
    _startGpsListener();
  }

  void checkInitialStatus() async {
    bool isEnabled = await Geolocator.isLocationServiceEnabled();
    emit(MapState.checkGpsStatus(isEnabled));
    if (isEnabled) {
      await Future.delayed(const Duration(seconds: 2));
      checkInitialTripStatus();
    }
  }

  void _startGpsListener() {
    Geolocator.getServiceStatusStream().listen((status) async {
      emit(
        MapState.checkGpsStatus(status == ServiceStatus.enabled),
      );
      if (status == ServiceStatus.enabled) {
        await Future.delayed(const Duration(seconds: 2));
        checkInitialTripStatus();
      }
    });
  }

  void getCurrentLocationAndSetSource() async {
    emit(const MapState.loadingLocation());
    final response = await _locationRepository.getCurrentPosition();
    response.when(
      success: (currentPosition) async {
        final initialLocation = LocationModel(
            latitude: currentPosition.latitude,
            longitude: currentPosition.longitude,
            address: await getAddressFromLatLng(
                LatLng(currentPosition.latitude, currentPosition.longitude)));

        final marker = _createMarker(
            id: 'source',
            location: initialLocation,
            label: 'Source',
            icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueAzure));

        _mapController?.animateCamera(
            CameraUpdate.newLatLngZoom(initialLocation.toLatLng(), 15));
        // Initial state after getting location is SourceSelected
        // Don't show details sheet for initial auto-location
        lastSelectedLocationForDetails = initialLocation;
        emit(MapState.sourceSelected(
          sourceLocation: initialLocation,
          markers: {marker},
          searchContext: SearchContext.source,
        ));
      },
      failure: (apiErrorModel) {
        emit(MapState.error(apiErrorModel.getAllErrorMessages()));
      },
    );
  }

  void cancelTrip(int tripId) async {
    emit(const MapState.tripLoading());
    final response = await _clientDriverLocationRepo.cancelTrip(tripId);
    response.when(
      success: (baseResponse) {
        emit(MapState.tripCancelled(baseResponse));
        checkInitialTripStatus();
      },
      failure: (apiErrorModel) {
        emit(MapState.error(apiErrorModel.getAllErrorMessages()));
      },
    );
  }

  // Selects source from map tap or search
  void selectSourceLocation(LocationModel location) {
    final marker = _createMarker(
        id: 'source',
        location: location,
        label: 'Source',
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure));
    _mapController?.animateCamera(CameraUpdate.newLatLng(location.toLatLng()));

    // Prepare to show details sheet
    lastSelectedLocationForDetails = location;

    emit(MapState.sourceSelected(
      sourceLocation: location,
      markers: {marker},
      searchContext: SearchContext.source,
      showSuggestions: false, // Ensure suggestions are hidden
    ));
  }

  // Moves from source selected to destination selection mode
  // Triggered by confirming source in the details sheet
  void confirmSourceAndSelectDestination() {
    state.whenOrNull(
      sourceSelected: (source, markers, _, __, ___, ____, _____) {
// Don't show details again immediately
        emit(MapState.selectingDestination(
          sourceLocation: source,
          markers: markers,
          searchContext: SearchContext.destination,
          isLoading: false,
          searchResults: [],
          isSearching: false,
          showSuggestions: false,
        ));
      },
    );
  }

  // Selects destination from map tap or search
  void selectDestinationLocation(LocationModel destination) {
    LocationModel? sourceLocation;
    Set<Marker> currentMarkers = {};

    state.whenOrNull(
      selectingDestination: (src, mkrs, _, __, ___, ____, _____, ______) {
        sourceLocation = src;
        currentMarkers = mkrs;
      },
      destinationSelected: (src, _, mkrs, __, ___) {
        sourceLocation = src;
        currentMarkers = mkrs;
      },
      routeCalculated: (src, _, mkrs, __, ___) {
        sourceLocation = src;
        currentMarkers = mkrs;
      },
    );

    if (sourceLocation == null) return; // Should not happen in valid flows

    final sourceMarker = currentMarkers.firstWhere(
        (m) => m.markerId.value == 'source',
        orElse: () => _createMarker(
            id: 'source',
            location: sourceLocation!,
            label: 'Source',
            icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueAzure)));
    final destinationMarker = _createMarker(
        id: 'destination',
        location: destination,
        label: 'Destination',
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed));

    _mapController
        ?.animateCamera(CameraUpdate.newLatLng(destination.toLatLng()));

    // Prepare to show details sheet
    lastSelectedLocationForDetails = destination;

    // Emit state indicating destination is selected, BEFORE calculating route
    // The UI listener will show the details sheet based on this state and the flag
    emit(MapState.destinationSelected(
      sourceLocation: sourceLocation!,
      destinationLocation: destination,
      markers: {sourceMarker, destinationMarker},
      searchContext: SearchContext.destination,
      isCalculatingRoute:
          false, // Route calculation happens after details confirmation (or immediately?)
      // Let's trigger route calc immediately for now, but details sheet shows first.
    ));

    // Trigger route calculation in background
    //calculateRoute(sourceLocation!, destination);
  }

  // Selects destination from map tap or search
  void confirmDestinationLocation(LocationModel destination) {
    LocationModel? sourceLocation;

    state.whenOrNull(
      selectingDestination: (src, mkrs, _, __, ___, ____, _____, ______) {
        sourceLocation = src;
      },
      destinationSelected: (src, _, mkrs, __, ___) {
        sourceLocation = src;
      },
      routeCalculated: (src, _, mkrs, __, ___) {
        sourceLocation = src;
      },
    );

    if (sourceLocation == null) return; // Should not happen in valid flows

    // Trigger route calculation in background
    calculateRoute(sourceLocation!, destination);
  }

  Future<void> handleMapTap(LatLng latLng) async {
    // Hide suggestions (relevant if search modal was somehow open)
    clearSearchResults(); // Clear results associated with modal

    final tappedLocation = LocationModel(
        latitude: latLng.latitude,
        longitude: latLng.longitude,
        address: await getAddressFromLatLng(
            LatLng(latLng.latitude, latLng.longitude)));

    state.maybeWhen(
      sourceSelected: (_, __, ___, ____, _____, ______, _______) {
        selectSourceLocation(tappedLocation);
      },
      selectingDestination:
          (_, __, ___, ____, _____, ______, _______, ________) {
        selectDestinationLocation(tappedLocation);
      },
      destinationSelected: (_, __, ___, ____, _____) {
        // If already selected, tapping map updates destination
        selectDestinationLocation(tappedLocation);
      },
      routeCalculated: (_, __, ___, ____, _____) {
        // If route shown, tapping map updates destination
        selectDestinationLocation(tappedLocation);
      },
      orElse: () {
        // Default: select as source if in initial/error state?
        // selectSourceLocation(tappedLocation);
      },
    );
  }

  Future<String> getAddressFromLatLng(LatLng position) async {
    // check internet connection
    var connectivityResult = await Connectivity().checkConnectivity();
    String? addressFromLatLng;
    if (connectivityResult.contains(ConnectivityResult.none)) {
      addressFromLatLng = 'لا يوجد اتصال بالإنترنت';
      print('❌ لا يوجد اتصال بالإنترنت');
      return '';
    }

    final result = await _addressNameRepo.getAddressFromLatLng(position);
    result.when(
      success: (geocodingResponse) {
        addressFromLatLng = geocodingResponse.getReadableComponents();
      },
      failure: (apiErrorModel) {
        addressFromLatLng = apiErrorModel.getAllErrorMessages();
      },
    );
    return addressFromLatLng!;
  }

  // --- Route Calculation ---
  Future<void> calculateRoute(
      LocationModel source, LocationModel destination) async {
    // Find the current markers before potentially emitting an error or new state
    Set<Marker> currentMarkers = state.maybeMap(
        destinationSelected: (s) => s.markers,
        routeCalculated: (s) => s.markers,
        orElse: () => {
              // Fallback: recreate markers if state is unexpected
              _createMarker(
                id: 'source',
                location: source,
                label: 'Source',
                icon: BitmapDescriptor.defaultMarkerWithHue(
                    BitmapDescriptor.hueAzure),
              ),
              _createMarker(
                  id: 'destination',
                  location: destination,
                  label: 'Destination',
                  icon: BitmapDescriptor.defaultMarkerWithHue(
                      BitmapDescriptor.hueRed)),
            })!;

    // Indicate loading route in the DestinationSelected state if needed
    // state.mapOrNull(destinationSelected: (s) => emit(s.copyWith(isCalculatingRoute: true)));

    final response =
        await _directionsRepository.getRouteCoordinates(source, destination);
    response.when(
      success: (coordinates) {
        if (coordinates.isEmpty) {
          emit(MapState.error('No route found.')); // Show error
          // Revert to DestinationSelected state without route?
          // emit(MapState.destinationSelected(sourceLocation: source, destinationLocation: destination, markers: currentMarkers, searchContext: SearchContext.destination, isCalculatingRoute: false));
          return;
        }
        final polyline = Polyline(
          polylineId: const PolylineId('route'),
          points: _polylineCoordinates(coordinates),
          color: Colors.blueAccent,
          width: 5,
        );

        // Emit RouteCalculated state only if we are currently in DestinationSelected state
        if (state is DestinationSelected) {
          emit(MapState.routeCalculated(
            sourceLocation: source,
            destinationLocation: destination,
            markers:
                currentMarkers, // Use markers from the DestinationSelected state
            polylines: {polyline},
            searchContext: SearchContext.destination,
          ));
          _zoomToFitRoute(_polylineCoordinates(coordinates));
        } else {
          // If state changed while calculating route (e.g., user tapped elsewhere),
          // don't emit RouteCalculated. The new state takes precedence.
          if (kDebugMode) {
            print("State changed during route calculation, discarding result.");
          }
        }
      },
      failure: (apiErrorModel) {
        if (kDebugMode) {
          print(
              "Error calculating route: ${apiErrorModel.getAllErrorMessages()}");
        }
        emit(MapState.error(
            'Failed to calculate route: ${apiErrorModel.getAllErrorMessages()}'));
        // Revert to DestinationSelected state without route?
        // state.mapOrNull(destinationSelected: (s) => emit(s.copyWith(isCalculatingRoute: false)));
      },
    );
  }

  // --- Search Functionality (Triggered from Modal) ---
  Future<void> searchPlaces(String query) async {
    SearchContext? currentContext;
    state.whenOrNull(
      sourceSelected: (loc, mkrs, ctx, _, __, ___, ____) {
        currentContext = ctx;
      },
      selectingDestination: (loc, mkrs, ctx, _, __, ___, ____, _____) {
        currentContext = ctx;
      },
    );
    if (currentContext == null) return; // Can only search in specific states

    // Update state to show searching indicator and query
    _updateSearchState(
        searchQuery: query, isSearching: true, searchResults: []);

    final results = await _placesRepository.getAutocomplete(query);
    // Update state with results, stop searching indicator
    results.when(
      success: (placePredictionList) {
        _updateSearchState(
            searchResults: placePredictionList, isSearching: false);
      },
      failure: (apiErrorModel) {
        if (kDebugMode) {
          print(
              "Error searching places: ${apiErrorModel.getAllErrorMessages()}");
        }
        _updateSearchState(isSearching: false, searchResults: []);
        emit(MapState.error(apiErrorModel.getAllErrorMessages()));
      },
    );
  }

  // Called when a suggestion is tapped in the modal
  Future<void> selectPlace(PlacePrediction placePrediction) async {
    SearchContext? currentContext;
    state.whenOrNull(
      sourceSelected: (loc, mkrs, ctx, _, __, ___, ____) {
        currentContext = ctx;
      },
      selectingDestination: (loc, mkrs, ctx, _, __, ___, ____, _____) {
        currentContext = ctx;
      },
    );
    if (currentContext == null) return; // Invalid state

    // Indicate loading details (can update state if needed)
    _updateSearchState(isLoading: true, searchResults: []);

    final result =
        await _placesRepository.getPlaceDetails(placePrediction.placeId);
    result.when(
      success: (locationDetails) {
        if (currentContext == SearchContext.source) {
          selectSourceLocation(locationDetails);
        } else {
          selectDestinationLocation(locationDetails);
        }
      },
      failure: (apiErrorModel) {
        if (kDebugMode) {
          print(
              "Error getting place details: ${apiErrorModel.getAllErrorMessages()}");
        }
        emit(MapState.error(
            'فشل في الحصول على تفاصيل المكان: ${apiErrorModel.getAllErrorMessages()}'));
        // Revert loading state if it was set
        _updateSearchState(isLoading: false);
      },
    );
  }

  // Clear search results, typically when modal is closed or search cleared
  void clearSearchResults() {
    _updateSearchState(searchQuery: '', searchResults: [], isSearching: false);
  }

  // Helper to update state during search without repeating logic
  void _updateSearchState({
    String? searchQuery,
    bool? isSearching,
    List<PlacePrediction>? searchResults,
    // Removed showSuggestions as it's implicit in the modal
    bool? isLoading, // Maybe add later if needed for modal loading state
  }) {
    state.mapOrNull(
      sourceSelected: (s) {
        emit(s.copyWith(
          searchQuery: searchQuery ?? s.searchQuery,
          isSearching: isSearching ?? s.isSearching,
          searchResults: searchResults ?? s.searchResults,
        ));
      },
      selectingDestination: (s) {
        emit(s.copyWith(
          searchQuery: searchQuery ?? s.searchQuery,
          isSearching: isSearching ?? s.isSearching,
          searchResults: searchResults ?? s.searchResults,
          isLoading: isLoading ?? s.isLoading,
        ));
      },
    );
  }

  // --- Editing Flow (Triggered from Overview Sheet - Not part of current task) ---
  void editSourceLocation() {
    LocationModel? sourceLocation;
    Set<Marker> currentMarkers = {};
    state.whenOrNull(
      destinationSelected: (src, _, mkrs, __, ___) {
        sourceLocation = src;
        currentMarkers = mkrs;
      },
      routeCalculated: (src, _, mkrs, __, ___) {
        sourceLocation = src;
        currentMarkers = mkrs;
      },
    );
    if (sourceLocation == null) return;
    final sourceMarker = currentMarkers.firstWhere(
        (m) => m.markerId.value == 'source',
        orElse: () => _createMarker(
            id: 'source',
            location: sourceLocation!,
            label: 'Source',
            icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueAzure)));
    emit(MapState.sourceSelected(
      sourceLocation: sourceLocation!,
      markers: {sourceMarker},
      searchContext: SearchContext.source,
    ));
// Ensure details sheet doesn't pop up
    // ... emit SourceSelected state ...
  }

  void editDestinationLocation() {
    LocationModel? sourceLocation;
    Set<Marker> currentMarkers = {};
    state.whenOrNull(
      destinationSelected: (src, _, mkrs, __, ___) {
        sourceLocation = src;
        currentMarkers = mkrs;
      },
      routeCalculated: (src, _, mkrs, __, ___) {
        sourceLocation = src;
        currentMarkers = mkrs;
      },
    );
    if (sourceLocation == null) return;
    final sourceMarker = currentMarkers.firstWhere(
        (m) => m.markerId.value == 'source',
        orElse: () => _createMarker(
            id: 'source',
            location: sourceLocation!,
            label: 'Source',
            icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueAzure)));
    emit(MapState.selectingDestination(
        sourceLocation: sourceLocation!,
        markers: {sourceMarker},
        searchContext: SearchContext.destination,
        isLoading: false,
        searchResults: [],
        isSearching: false,
        showSuggestions: false));
// Ensure details sheet doesn't pop up
    // ... emit SelectingDestination state ...
  }

  // --- Helper Methods ---
  Marker _createMarker({
    required String id,
    required LocationModel location,
    required String label,
    required BitmapDescriptor icon,
  }) {
    return Marker(
      markerId: MarkerId(id),
      position: location.toLatLng(),
      infoWindow: InfoWindow(
          title:
              '$label: ${location.address ?? 'Lat: ${location.latitude.toStringAsFixed(4)}, Lng: ${location.longitude.toStringAsFixed(4)}'}'),
      icon: icon,
    );
  }

  void _zoomToFitRoute(List<LatLng> points) {
    if (points.isEmpty || _mapController == null) return;

    LatLngBounds bounds;
    if (points.length == 1) {
      bounds = LatLngBounds(southwest: points.first, northeast: points.first);
    } else {
      bounds = LatLngBounds(
        southwest: LatLng(
          points.map((p) => p.latitude).reduce((a, b) => a < b ? a : b),
          points.map((p) => p.longitude).reduce((a, b) => a < b ? a : b),
        ),
        northeast: LatLng(
          points.map((p) => p.latitude).reduce((a, b) => a > b ? a : b),
          points.map((p) => p.longitude).reduce((a, b) => a > b ? a : b),
        ),
      );
    }

    _mapController!.animateCamera(
        CameraUpdate.newLatLngBounds(bounds, 50.0)); // 50.0 padding
  }

  // --- Driver Tracking Logic ---

// Call this when the driver accepts the ride
  Future<void> driverAcceptedRide(DriverModel driver) async {
    // Extract pickup location from current state
    final pickupLocation = state.mapOrNull(
      routeCalculated: (s) => s.sourceLocation,
      // Add other states if necessary
    );

    if (pickupLocation == null) {
      emit(MapState.error(
          "Cannot start driver tracking: Pickup location not found in current state."));
      return;
    }

    // Cancel any previous tracking or simulation
    _driverLocationSubscription?.cancel();
    _driverSimulationTimer?.cancel();

    // Generate a simulated starting point near the pickup location
    final initialDriverLat = 31.5010;
    final initialDriverLng = 34.4668;
    LocationModel currentDriverLocation = LocationModel(
      latitude: initialDriverLat,
      longitude: initialDriverLng,
      address: "Driver Location",
    );

    // Emit initial state
    await _updateDriverRoute(driver, pickupLocation, currentDriverLocation);

    // // Start driver movement simulation
    // final driverLocationStream =
    //     _simulateDriverMovement(currentDriverLocation, pickupLocation);
    // _driverLocationSubscription =
    //     driverLocationStream.listen((newDriverLocation) {
    //   _updateDriverRoute(driver, pickupLocation, newDriverLocation);
    // });
  }

  Future<void> _updateDriverRoute(DriverModel driver, LocationModel pickup,
      LocationModel driverLocation) async {
    final result =
        await _directionsRepository.getRouteCoordinates(driverLocation, pickup);
    result.when(
      success: (coordinates) {
        final driverMarker = _createMarker(
          id: 'driver',
          location: driverLocation,
          label: driver.name,
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
          // icon: await BitmapDescriptor.fromAssetImage(ImageConfiguration(size: Size(48, 48)), 'assets/car_icon.png'),
        );

        final pickupMarker = _createMarker(
          id: 'source',
          location: pickup,
          label: 'Pickup',
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        );

        final polyline = Polyline(
          polylineId: const PolylineId('driver_route'),
          points: _polylineCoordinates(coordinates),
          color: Colors.green,
          width: 5,
        );

        final distance = sqrt(
          pow(pickup.latitude - driverLocation.latitude, 2) +
              pow(pickup.longitude - driverLocation.longitude, 2),
        );

        // Assume average speed of 30 km/h (8.33 m/s)
        final etaSeconds = (distance * 111000 / 8.33).round(); // 1 deg ≈ 111km
        final etaMinutes = (etaSeconds / 60).ceil();

        emit(MapState.driverEnRoute(
          sourceLocation: pickup,
          driver: driver,
          driverLocation: driverLocation,
          markers: {pickupMarker, driverMarker},
          polylines: {polyline},
          eta: "$etaMinutes min",
        ));

        _zoomToFitDriverRoute(driverLocation, pickup);
      },
      failure: (apiErrorModel) {
        if (kDebugMode) print("Error updating driver route: $e");

        emit(MapState.error(apiErrorModel.getAllErrorMessages()));

        state.mapOrNull(driverEnRoute: (s) {
          emit(s.copyWith(polylines: {})); // Remove polyline on error
        });
      },
    );
  }

  List<LatLng> _polylineCoordinates(List<PointLatLng> pointLatLng) => pointLatLng
      .map((point) => LatLng(point.latitude, point.longitude))
      .toList();

  void _zoomToFitDriverRoute(LocationModel driverLoc, LocationModel pickupLoc) {
    final controller = _mapController;
    if (controller == null) return;

    final southwest = LatLng(
      min(driverLoc.latitude, pickupLoc.latitude),
      min(driverLoc.longitude, pickupLoc.longitude),
    );
    final northeast = LatLng(
      max(driverLoc.latitude, pickupLoc.latitude),
      max(driverLoc.longitude, pickupLoc.longitude),
    );

    // If points are very close, expand bounds slightly to prevent zooming too far in
    final minDelta = 0.0005; // ~50m
    final latDelta = (northeast.latitude - southwest.latitude).abs();
    final lngDelta = (northeast.longitude - southwest.longitude).abs();

    final adjustedSouthwest = LatLng(
      southwest.latitude - (latDelta < minDelta ? minDelta : 0),
      southwest.longitude - (lngDelta < minDelta ? minDelta : 0),
    );
    final adjustedNortheast = LatLng(
      northeast.latitude + (latDelta < minDelta ? minDelta : 0),
      northeast.longitude + (lngDelta < minDelta ? minDelta : 0),
    );

    final bounds = LatLngBounds(
      southwest: adjustedSouthwest,
      northeast: adjustedNortheast,
    );

    controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 80.0));
  }

  Future<void> requestOrderFromDriverClient(
      NearestDriversBodyRequest nearestDriversBodyRequest) async {
    emit(const MapState.requestDriverLoading());
    final userData = await SharedPrefHelper.getUser();
    final result = await _clientDriverLocationRepo.requestOrderFromDriverClient(
        userData!.user!.id, nearestDriversBodyRequest);
    result.when(
      success: (nearestDriverResponse) =>
          emit(MapState.requestDriverSuccess(nearestDriverResponse)),
      failure: (apiErrorModel) =>
          emit(MapState.requestDriverError(apiErrorModel)),
    );
  }

  Future<void> sendRequestOrderFromDriverClient(
      int requestId, int clientId, int trainerId) async {
    emit(const MapState.sendRequestLoading());
    final result = await _clientDriverLocationRepo
        .sendRequestOrderFromDriverClient(requestId, clientId, trainerId);
    result.when(
      success: (clientRequestOrderResponse) {
        emit(
          MapState.sendRequestSuccess(clientRequestOrderResponse),
        );
        checkInitialTripStatus();
      },
      failure: (apiErrorModel) =>
          emit(MapState.sendRequestError(apiErrorModel)),
    );
  }

  void setMapController(GoogleMapController controller) {
    _mapController = controller;
  }

  void checkInitialTripStatus() async {
    emit(const MapState.checkingTripStatus());

    if (!await LocationPermissionService().checkAndRequest()) {
      emit(const MapState.locationPermissionError(
          "يجب عليك تفعيل الوصول إلى الموقع لاستخدام التطبيق."));
      return;
    }

    final getUser = await SharedPrefHelper.getUser();
    final result =
        await _clientDriverLocationRepo.checkTripStatus(getUser!.user!.id);
    result.when(
      success: (tripStatusResponse) {
        _handleTripStatusResponse(tripStatusResponse);
      },
      failure: (apiErrorModel) async {
        print("Error checking initial trip status: $e");
        emit(const MapState.error(
            "Could not check trip status. Please try again."));
        await Future.delayed(const Duration(seconds: 2));
        if (state is Error) {
          getCurrentLocationAndSetSource();
        }
      },
    );
  }

  late final Map<int, Future<void> Function(TripData)> _tripStatusHandlers = {
    0: _handlePendingTrip,
    1: _handleAcceptedTrip,
    2: _handleStartedTrip,
    3: _handleCancelledTrip,
    4: _handleExpiredTrip,
  };

  void _handleTripStatusResponse(TripStatusResponse response) async {
    if (response.data == null) {
      getCurrentLocationAndSetSource();
      return;
    }

    final tripData = response.data!;
    final handler =
        _tripStatusHandlers[tripData.accepted] ?? _handleUnknownStatus;
    await handler(tripData);
  }

  Future<void> _handlePendingTrip(TripData tripData) async {
    final source = LocationModel(
      latitude: double.tryParse(tripData.latFrom!) ?? 0.0,
      longitude: double.tryParse(tripData.lonFrom!) ?? 0.0,
      address: '',
    );
    final destination = LocationModel(
      latitude: double.tryParse(tripData.latTo!) ?? 0.0,
      longitude: double.tryParse(tripData.lonTo!) ?? 0.0,
      address: '',
    );

    final markers = {
      _createMarker(
        id: 'source',
        location: source,
        label: 'Source',
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
      _createMarker(
        id: 'destination',
        location: destination,
        label: 'Destination',
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ),
    };

    Set<Polyline> polylines = {};

    final result =
        await _directionsRepository.getRouteCoordinates(source, destination);

    _handleRouteResult(
      driverLocation: source.toLatLng(),
      targetLocationModel: destination,
      tripData: tripData,
      markers: markers,
      polylines: polylines,
      result: result,
    );

    emit(MapState.waitingForDriverAcceptance(
      tripData: tripData,
      markers: markers,
      polylines: polylines
    ));
  }

  Future<void> _handleAcceptedTrip(TripData tripData) async {
    _startDriverTracking(tripData, isEnRouteToPickup: true);
  }

  Future<void> _handleStartedTrip(TripData tripData) async {
    _startDriverTracking(tripData, isEnRouteToPickup: false);
  }

  Future<void> _handleCancelledTrip(TripData tripData) async {
    getCurrentLocationAndSetSource();
  }

  Future<void> _handleExpiredTrip(TripData tripData) async {
    if (tripData.tripRate == 0) {
      emit(MapState.tripExpired(tripData: tripData));
    } else {
      getCurrentLocationAndSetSource();
    }
  }

  Future<void> _handleUnknownStatus(TripData tripData) async {
    emit(MapState.error("Unknown accepted status: ${tripData.accepted}"));
    getCurrentLocationAndSetSource();
  }

  void _startDriverTracking(TripData tripData,
      {required bool isEnRouteToPickup}) {
    final driverId = tripData.driverId;
    print("Starting Firebase tracking for driver: $driverId");

    _driverLocationSubscription?.cancel();
    _offlineCheckTimer?.cancel();

    final driverLocationRef =
        FirebaseDatabase.instance.ref('locations/driver_$driverId');

    if (isEnRouteToPickup) {
      emit(MapState.driverEnRouteToPickup(
          tripData: tripData,
          driverId: driverId!,
          onlineStatus: DriverOnlineStatus.unknown));
    } else {
      emit(MapState.tripInProgress(
          tripData: tripData,
          driverId: driverId!,
          onlineStatus: DriverOnlineStatus.unknown));
    }

    _driverLocationSubscription = driverLocationRef.onValue.listen(
      (DatabaseEvent event) {
        _offlineCheckTimer?.cancel();
        if (event.snapshot.value != null) {
          try {
            final data = Map<String, dynamic>.from(event.snapshot.value as Map);
            final lat = data['latitude'] as double?;
            final lng = data['longitude'] as double?;
            final timestampMillis = data['timestamp'] as int?;
            if (lat != null && lng != null && timestampMillis != null) {
              final driverLocation = LatLng(lat, lng);
              final lastUpdateTimestamp =
                  DateTime.fromMillisecondsSinceEpoch(timestampMillis);
              // Process the update (check status, calculate route/markers)
              _processFirebaseLocationUpdate(driverLocation,
                  lastUpdateTimestamp, tripData, isEnRouteToPickup);
            } else {
              print("Firebase data format error: Missing lat/lng/timestamp");
              _updateStateWithDriverStatus(null, tripData, isEnRouteToPickup);
            }
          } catch (e) {
            print("Error parsing Firebase data: $e");
            _updateStateWithDriverStatus(null, tripData, isEnRouteToPickup);
          }
        } else {
          print("Firebase snapshot is null for driver $driverId");
          _updateStateWithDriverStatus(null, tripData, isEnRouteToPickup);
        }
      },
      onError: (error) {
        print("Firebase stream error for driver $driverId: $error");
        _offlineCheckTimer?.cancel();
        emit(MapState.error("Connection error tracking driver."));
      },
    );
  }

  // Renamed function to process the update fully
  Future<void> _processFirebaseLocationUpdate(
      LatLng driverLocation,
      DateTime lastUpdateTimestamp,
      TripData tripData,
      bool isEnRouteToPickup) async {
    Set<Marker> markers = {};
    Set<Polyline> polyline = {};
    LocationModel? targetLocationModel;
    LocationModel driverLocationModel = LocationModel(
        latitude: driverLocation.latitude,
        longitude: driverLocation.longitude,
        address: "Driver"); // Basic model

    // Determine target (pickup or destination)
    if (isEnRouteToPickup) {
      targetLocationModel = LocationModel(
          latitude: double.tryParse(tripData.latFrom!) ?? 0.0,
          longitude: double.tryParse(tripData.lonFrom!) ?? 0.0,
          address: "Pickup");
      markers.add(_createMarker(
          id: 'pickup',
          location: targetLocationModel,
          label: 'Pickup',
          icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueAzure)));
    } else {
      // En route to destination
      targetLocationModel = LocationModel(
          latitude: double.tryParse(tripData.latTo!) ?? 0.0,
          longitude: double.tryParse(tripData.lonTo!) ?? 0.0,
          address: "Destination");
      markers.add(_createMarker(
          id: 'destination',
          location: targetLocationModel,
          label: 'Destination',
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed)));
    }
    // Add driver marker
    markers.add(
      _createMarker(
        id: 'driver',
        location: driverLocationModel,
        label: 'Driver',
        icon: await BitmapDescriptor.asset(
          const ImageConfiguration(size: Size(48, 48)),
          'assets/images/car_driver_marker_image.png',
        ),
      ),
    );

    // Calculate route from driver to target
    final result = await _directionsRepository.getRouteCoordinates(
        driverLocationModel, targetLocationModel);

    _handleRouteResult(
      result: result,
      driverLocation: driverLocation,
      targetLocationModel: targetLocationModel,
      tripData: tripData,
      markers: markers,
      polylines: polyline,
    );
    // Emit the final state with updated status, location, markers, and polylines
    _updateStateWithDriverStatus(
      driverLocation,
      tripData,
      isEnRouteToPickup,
      lastUpdateTimestamp: lastUpdateTimestamp,
      markers: markers,
      polylines: polyline,
    );
  }

  void _handleRouteResult({
    required ApiResult<List<PointLatLng>> result,
    required LatLng driverLocation,
    required LocationModel targetLocationModel,
    required TripData tripData,
    required Set<Marker> markers,
    required Set<Polyline> polylines,
  }) async {
    result.when(
      success: (coordinates) {
        if (coordinates.isNotEmpty) {
          polylines.add(Polyline(
            polylineId: const PolylineId('driver_route'),
            points: _polylineCoordinates(coordinates),
            color: ColorsManager.appPrimaryColor,
            width: 5,
          ));

          // Zoom to fit both points
          _zoomToFitRoute([driverLocation, targetLocationModel.toLatLng()]);
        } else {
          print("Could not calculate route for driver ${tripData.driverId}");
        }
      },
      failure: (apiErrorModel) {
        print(
            "Error calculating route or creating markers: ${apiErrorModel.message}");
        final currentState = state;
        if (currentState is DriverEnRouteToPickup) {
          markers.addAll(currentState.markers);
          polylines.addAll(currentState.polylines);
        } else if (currentState is TripInProgress) {
          markers.addAll(currentState.markers);
          polylines.addAll(currentState.polylines);
        } else if (currentState is WaitingForDriverAcceptance) {
          markers.addAll(currentState.markers);
          polylines.addAll(currentState.polylines);
        }
      },
    );
  }

  void _updateStateWithDriverStatus(
    LatLng? driverLocation,
    TripData tripData,
    bool isEnRouteToPickup, {
    DateTime? lastUpdateTimestamp,
    Set<Marker> markers = const {},
    Set<Polyline> polylines = const {},
  }) {
    if (isEnRouteToPickup) {
      final currentState = state;
      // Preserve location if new one is null (e.g., during offline status update)
      LatLng? effectiveLocation = driverLocation ??
          (currentState is DriverEnRouteToPickup
              ? currentState.driverLocation
              : null);
      // Preserve markers/polylines if new ones are empty (e.g., during offline status update)
      Set<Marker> effectiveMarkers = markers.isNotEmpty
          ? markers
          : (currentState is DriverEnRouteToPickup
              ? currentState.markers
              : const {});
      Set<Polyline> effectivePolylines = polylines.isNotEmpty
          ? polylines
          : (currentState is DriverEnRouteToPickup
              ? currentState.polylines
              : const {});

      emit(MapState.driverEnRouteToPickup(
        tripData: tripData,
        driverId: tripData.driverId!,
        driverLocation: effectiveLocation,
        lastUpdateTimestamp: lastUpdateTimestamp,
        markers: effectiveMarkers,
        polylines: effectivePolylines,
      ));
    } else {
      // Trip In Progress
      final currentState = state;
      LatLng? effectiveLocation = driverLocation ??
          (currentState is TripInProgress ? currentState.driverLocation : null);
      Set<Marker> effectiveMarkers = markers.isNotEmpty
          ? markers
          : (currentState is TripInProgress ? currentState.markers : const {});
      Set<Polyline> effectivePolylines = polylines.isNotEmpty
          ? polylines
          : (currentState is TripInProgress
              ? currentState.polylines
              : const {});

      emit(MapState.tripInProgress(
        tripData: tripData,
        driverId: tripData.driverId!,
        driverLocation: effectiveLocation,
        lastUpdateTimestamp: lastUpdateTimestamp,
        markers: effectiveMarkers,
        polylines: effectivePolylines,
      ));
    }
  }

  void emitReviewTrainerClientStates(TripData tripData) async {
    emit(const MapState.tripLoading());
    final response = await _clientDriverLocationRepo.reviewDriverClient(
        tripData.id!,
        ReviewBodyRequest(
            clientId: tripData.client!.id,
            starsNumber: starsNumber,
            note: commentController.text,
            targetId: tripData.driverId!,
            targetKeyName: 'driver_id'));
    response.when(
      success: (reservationsResponse) async {
        emit(MapState.ratingDriverSuccess(reservationsResponse));
        checkInitialTripStatus();
      },
      failure: (apiErrorModel) {
        emit(
          MapState.error(
            apiErrorModel.getAllErrorMessages(),
          ),
        );
      },
    );
  }

  @override
  Future<void> close() {
    _offlineCheckTimer?.cancel();
    return super.close();
  }
}
