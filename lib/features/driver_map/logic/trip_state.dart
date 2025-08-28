import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/client_request_order_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/location_model.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/trip_status_response.dart';
import 'package:badry_flutter_app/features/location_map/data/model/nearest_trainers_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'trip_state.freezed.dart';

@freezed
abstract class TripState with _$TripState {
  const factory TripState.initial() = Initial;

  const factory TripState.loading() = Loading;

  const factory TripState.error(ApiErrorModel apiErrorModel) = Error;

  const factory TripState.loaded({
    TripStatusResponse? tripStatusResponse,
    LocationModel? currentDriverLocation,
    LatLng? currentLocationLatLng,
  }) = Loaded;

  const factory TripState.updatePolylinesOnLocationUpdate({
    TripStatusResponse? tripStatusResponse,
  }) = UpdatePolylinesOnLocationUpdate;

  const factory TripState.acceptedTrip(
    ClientRequestOrderResponse clientRequestOrderResponse,
  ) = AcceptedTrip;

  const factory TripState.unacceptedTrip(
    BaseResponse baseResponse,
  ) = UnacceptedTrip;

  const factory TripState.saveLocation(
    NearestTrainersResponse  nearestTrainersResponse ,
  ) = SaveLocation;

  const factory TripState.startTrip(
    BaseResponse baseResponse,
  ) = StartTrip;

  const factory TripState.cancelledTrip(
    BaseResponse baseResponse,
  ) = CancelledTrip;

  const factory TripState.endTrip(
    BaseResponse baseResponse,
  ) = EndTrip;

   // For Check Enable/Disable GPS
  const factory TripState.checkGpsStatus(bool isEnabled) = CheckGpsStatus;
}
