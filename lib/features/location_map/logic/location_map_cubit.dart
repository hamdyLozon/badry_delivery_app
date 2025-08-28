import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/firebase_real_time_helper.dart';
import 'package:badry_flutter_app/core/helper/location_permission_service.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/shared/data/repo/address_name_repo.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/location_map/data/model/save_location_body_request.dart';
import 'package:badry_flutter_app/features/location_map/data/repo/location_repo.dart';
import 'package:badry_flutter_app/features/location_map/logic/location_map_state.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationMapCubit extends Cubit<LocationMapState> {
  final LocationRepo _locationRepo;
  final AddressNameRepo _addressNameRepo;

  LocationMapCubit(this._locationRepo, this._addressNameRepo)
      : super(const LocationMapState.initial()) {
    _startGpsListener();
  }

  /// Public method to trigger location fetching and state emitting
  Future<void> getCurrentLocationState() async {
    emit(const LocationMapState.locationMapLoading());

    try {
      final hasPermission = await LocationPermissionService().checkAndRequest();
      if (!hasPermission) {
        emit(const LocationMapState.locationPermissionError(
            "يجب عليك تفعيل الوصول إلى الموقع لاستخدام التطبيق."));
        return;
      }

      final position = await _getCurrentPosition();

      final savedLat =
          await SharedPrefHelper.getDouble(SharedPrefKeys.latitude);
      final savedLng =
          await SharedPrefHelper.getDouble(SharedPrefKeys.longitude);

      final isSavedEmpty = savedLat == 0.0 && savedLng == 0.0;
      final currentLatLng = isSavedEmpty
          ? LatLng(position.latitude, position.longitude)
          : LatLng(savedLat, savedLng);

      emit(LocationMapState.locationMapLoaded(currentLatLng, true));
      await getAddressFromLatLng(LatLng(position.latitude, position.longitude));
    } catch (e) {
      emit(LocationMapState.locationMapError("Failed to get location: $e"));
    }
  }

  /// Save user location to both local and remote sources
  Future<void> saveUserLocation(LatLng position, UserRole userRole) async {
    emit(const LocationMapState.saveTrainerLocationLoading());

    final userData = await SharedPrefHelper.getUser();
    final userId = userData!.user!.id;

    await SharedPrefHelper.setData(SharedPrefKeys.latitude, position.latitude);
    await SharedPrefHelper.setData(
        SharedPrefKeys.longitude, position.longitude);

    final response = await _locationRepo.saveTrainerLocation(
      SaveLocationBodyRequest(
          latitude: position.latitude, longitude: position.longitude),
      userId,
    );

    response.when(
      success: (data) async {
        _saveLocationToFirebase(userRole, position, userId);

        final latEmpty = double.tryParse(userData.user!.latitude ?? '0') == 0;
        final lngEmpty = double.tryParse(userData.user!.longitude ?? '0') == 0;

        if ((userRole == UserRole.driver || userRole == UserRole.trainer) &&
            latEmpty &&
            lngEmpty) {
          _updateUserLatLng(userData, position);
        }

        emit(LocationMapState.saveTrainerLocationSuccess(data));
      },
      failure: (error) {
        emit(LocationMapState.saveTrainerLocationError(error));
      },
    );
  }

  /// Check if location service is enabled and fetch state
  Future<void> checkInitialStatus() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (enabled) {
      await getCurrentLocationState();
    } else {
      emit(LocationMapState.locationMapLoaded(LatLng(0, 0), false));
    }
  }

  /// Get user role from shared preferences
  Future<UserRole> getUserRole() async {
    final roleNumber = await SharedPrefHelper.getInt(SharedPrefKeys.role);
    return UserRole.mapRole(roleNumber);
  }

  void _startGpsListener() {
    Geolocator.getServiceStatusStream().listen((status) {
      if (status == ServiceStatus.enabled) {
        getCurrentLocationState();
      } else {
        emit(LocationMapState.locationMapLoaded(LatLng(0, 0), false));
      }
    });
  }

  Future<Position> _getCurrentPosition() {
    final locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );
    return Geolocator.getCurrentPosition(locationSettings: locationSettings);
  }

  Future<void> getAddressFromLatLng(LatLng position) async {
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity.contains(ConnectivityResult.none)) {
      emit(
          LocationMapState.changeLocation('لا يوجد اتصال بالإنترنت', position));
      print('❌ لا يوجد اتصال بالإنترنت');
      return;
    }

    final result = await _addressNameRepo.getAddressFromLatLng(position);
    result.when(
      success: (data) {
        emit(
          LocationMapState.changeLocation(
              data.getReadableComponents(), position),
        );
      },
      failure: (error) {
        emit(LocationMapState.changeLocation(
            error.getAllErrorMessages(), position));
      },
    );
  }

  void _saveLocationToFirebase(UserRole role, LatLng pos, int userId) async {
    final firebaseHelper = FirebaseRealTimeHelper();
    if (role == UserRole.trainer) {
      if (await firebaseHelper.checkIfTrainerLocationExists(userId)) {
        firebaseHelper.updateTrainerLocationParameter(
          userId,
          latitude: pos.latitude,
          longitude: pos.longitude,
        );
      } else {
        firebaseHelper.saveTrainerLocation(
            userId, pos.latitude, pos.longitude, false);
      }
    } else if (role == UserRole.driver) {
      firebaseHelper.saveDriverLocation(userId, pos.latitude, pos.longitude,
          isActiveByAdmin: true);
    }
  }

  Future<void> _updateUserLatLng(AuthData userData, LatLng position) async {
    final updatedUser = userData.user!.copyWith(
      latitude: '${position.latitude}',
      longitude: '${position.longitude}',
    );
    await SharedPrefHelper.updateUser(AuthData(user: updatedUser));
  }
}
