import 'package:badry_flutter_app/core/helper/geolocation_service.dart';
import 'package:badry_flutter_app/core/helper/location_service.dart';
import 'package:badry_flutter_app/core/networking/api_error_handler.dart';
import 'package:badry_flutter_app/core/shared/data/repo/address_name_repo.dart';
import 'package:badry_flutter_app/features/admin_map/logic/admin_map_state.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AdminMapCubit extends Cubit<AdminMapState> {
  final LocationService _locationService;
  final AddressNameRepo _addressNameRepo;

  CameraPosition? _initialCameraPosition;
  Stream<Marker?>? _markerStream;

  AdminMapCubit(
    LocationService locationService,
    GeolocationService geolocationService,
    this._addressNameRepo,
  )   : _locationService = locationService,
        super(const AdminMapState.initial());

  CameraPosition? get initialCameraPosition => _initialCameraPosition;
  Stream<Marker?>? get markerStream => _markerStream;

  Future<void> getAddressFromLatLng(LatLng position) async {
    emit(AdminMapState.getLocationNameLoading());

    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity.contains(ConnectivityResult.none)) {
      emit(
        AdminMapState.getLocationNameError(
          ApiErrorHandler.handle('لا يوجد اتصال بالإنترنت'),
        ),
      );

      print('❌ لا يوجد اتصال بالإنترنت');
      return;
    }

    final result = await _addressNameRepo.getAddressFromLatLng(position);
    result.when(
      success: (geocodingResponse) {
        emit(
          AdminMapState.getLocationNameSuccess(
            geocodingResponse.getReadableComponents(),
          ),
        );
      },
      failure: (apiErrorModel) {
        emit(
          AdminMapState.getLocationNameError(apiErrorModel),
        );
      },
    );
  }

  Future<void> loadMap(UserData userData) async {
    try {
      emit(const AdminMapState.loadingCurrentLocation());

      final LatLng currentLatLng = LatLng(
          double.parse(userData.latitude!), double.parse(userData.longitude!));

      _initialCameraPosition = CameraPosition(
        target: currentLatLng,
        zoom: 15.0,
      );

      _markerStream =
          _locationService.getUserStreamById(userData.idForFirebase!);

      getAddressFromLatLng(_initialCameraPosition!.target);

      emit(
        AdminMapState.loadSuccess(
          initialCameraPosition: _initialCameraPosition!,
          markerStream: _markerStream!,
          isGpsEnabled: true,
        ),
      );
    } catch (e) {
      emit(AdminMapState.loadFailure(e.toString()));
    }
  }
}
