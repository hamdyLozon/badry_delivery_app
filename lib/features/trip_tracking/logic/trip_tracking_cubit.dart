import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'trip_tracking_state.dart';

class TripTrackingCubit extends Cubit<TripTrackingState> {
  TripTrackingCubit({this.isTestMode = false})
      : super(const TripTrackingState.initial());

  // Toggle for test mode (fake tracking)
  final bool isTestMode;

  // Map controller
  GoogleMapController? mapController;

  // Location service
  final Location _location = Location();
  StreamSubscription<LocationData>? _locationSubscription;

  // Map markers and polylines
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};

  // Colors
  static const Color primaryColor = Color(0xFFFFC107);
  static const Color purpleRouteColor = Color(0xFF5E35B1);

  // Source and destination locations
  static const LatLng sourceLocation = LatLng(24.7136, 46.6753);
  static const LatLng destinationLocation = LatLng(24.7255, 46.6468);

  void initializeMap() {
    _addInitialMarkers();
    _addInitialRoute();
    _initializeLocationService();
  }

  void _addInitialMarkers() async {
    final BitmapDescriptor source = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/ic_source.png',
    );

    _markers.add(
      Marker(
        markerId: const MarkerId('source'),
        position: sourceLocation,
        icon: source,
      ),
    );

    _markers.add(
      Marker(
        markerId: const MarkerId('destination'),
        position: destinationLocation,
        icon: BitmapDescriptor.defaultMarker,
      ),
    );
  }

  void _addInitialRoute() {
    _polylines.add(
      Polyline(
        polylineId: const PolylineId('route'),
        points: [
          sourceLocation,
          const LatLng(24.7200, 46.6700),
          const LatLng(24.7220, 46.6600),
          destinationLocation
        ],
        color: purpleRouteColor,
        width: 5,
      ),
    );
  }

  Future<void> _initializeLocationService() async {
    emit(const TripTrackingState.loading());

    if (isTestMode) {
      _startFakeLocationTracking();
      return;
    }

    bool serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) {
        emit(const TripTrackingState.locationServiceDisabled());
        return;
      }
    }

    PermissionStatus permissionStatus = await _location.hasPermission();
    if (permissionStatus == PermissionStatus.denied) {
      permissionStatus = await _location.requestPermission();
      if (permissionStatus != PermissionStatus.granted) {
        emit(const TripTrackingState.locationPermissionDenied());
        return;
      }
    }

    _startRealLocationTracking();
  }

  void _startRealLocationTracking() {
    _locationSubscription =
        _location.onLocationChanged.listen((LocationData locationData) {
      final currentLatLng =
          LatLng(locationData.latitude!, locationData.longitude!);
      _updateDriverMarker(currentLatLng);
      emit(TripTrackingState.trackingStarted(
        markers: _markers,
        polylines: _polylines,
        currentLocation: currentLatLng,
      ));
    });
  }

  void _startFakeLocationTracking() {
    final fakeRoute = [
      const LatLng(24.7136, 46.6753),
      const LatLng(24.7150, 46.6720),
      const LatLng(24.7180, 46.6680),
      const LatLng(24.7210, 46.6620),
      const LatLng(24.7255, 46.6468),
    ];

    int index = 0;
    Timer.periodic(const Duration(seconds: 2), (timer) {
      if (index >= fakeRoute.length) {
        timer.cancel();
        return;
      }

      final currentLatLng = fakeRoute[index++];
      _updateDriverMarker(currentLatLng);
      emit(TripTrackingState.trackingStarted(
        markers: _markers,
        polylines: _polylines,
        currentLocation: currentLatLng,
      ));
    });
  }

  void _updateDriverMarker(LatLng position) {
    _markers.removeWhere((marker) => marker.markerId.value == 'driver');
    _markers.add(
      Marker(
        markerId: const MarkerId('driver'),
        position: position,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
    );
  }

  void startTrip() {
    if (_locationSubscription == null && !isTestMode) {
      _startRealLocationTracking();
    } else if (_locationSubscription == null && isTestMode) {
      _startFakeLocationTracking();
    }

    final currentDriver = _markers.firstWhere(
      (m) => m.markerId.value == 'driver',
      orElse: () =>
          Marker(markerId: MarkerId('driver'), position: sourceLocation),
    );

    emit(TripTrackingState.tripStarted(
      markers: _markers,
      polylines: _polylines,
      currentLocation: currentDriver.position,
    ));
  }

  void endTrip() {
    _locationSubscription?.cancel();
    _locationSubscription = null;

    emit(const TripTrackingState.tripEnded());
  }

  @override
  Future<void> close() {
    _locationSubscription?.cancel();
    return super.close();
  }
}
