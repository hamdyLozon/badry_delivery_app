import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/client_request_order_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_driver_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/place_autocomplete_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/driver_model.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/location_model.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/trip_status_response.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/review_trainer_client_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'map_state.freezed.dart';

enum SearchContext { source, destination }
enum DriverOnlineStatus { online, offline, unknown }

@freezed
abstract class MapState with _$MapState {
  const factory MapState.initial() = Initial;

  // State while checking trip status via API
  const factory MapState.checkingTripStatus() = CheckingTripStatus;

  const factory MapState.readyToBook({
    LocationModel? initialLocation, // User\'s current location (optional)
    @Default({}) Set<Marker> markers,
  }) = ReadyToBook;

  const factory MapState.locationPermissionError(String message) =
      LocationPermissionError;

  const factory MapState.loadingLocation() = LoadingLocation;

  const factory MapState.sourceSelected({
    required LocationModel sourceLocation,
    required Set<Marker> markers,
    @Default(SearchContext.source) SearchContext searchContext,
    @Default('') String searchQuery,
    @Default([]) List<PlacePrediction> searchResults,
    @Default(false) bool showSuggestions,
    @Default(false) bool isSearching,
  }) = SourceSelected;

  const factory MapState.selectingDestination({
    required LocationModel sourceLocation,
    required Set<Marker> markers,
    @Default(SearchContext.destination) SearchContext searchContext,
    @Default('') String searchQuery,
    @Default([]) List<PlacePrediction> searchResults,
    @Default(false) bool showSuggestions,
    @Default(false) bool isSearching,
    // Keep isLoading for potential future use within this state
    @Default(false) bool isLoading,
  }) = SelectingDestination;

  const factory MapState.destinationSelected({
    required LocationModel sourceLocation,
    required LocationModel destinationLocation,
    required Set<Marker> markers,
    @Default(SearchContext.destination)
    SearchContext searchContext, // Context might still be relevant
    @Default(false) bool isCalculatingRoute,
  }) = DestinationSelected;

  const factory MapState.routeCalculated({
    required LocationModel sourceLocation,
    required LocationModel destinationLocation,
    required Set<Marker> markers,
    required Set<Polyline> polylines,
    @Default(SearchContext.destination)
    SearchContext searchContext, // Context might still be relevant
  }) = RouteCalculated;

  const factory MapState.driverEnRoute({
    required LocationModel sourceLocation, // User's pickup location
    required DriverModel driver,
    required LocationModel driverLocation, // Driver's current location
    required Set<Marker> markers, // Includes pickup and driver markers
    required Set<Polyline> polylines, // Route from driver to pickup
    String? eta, // Optional ETA display
  }) = DriverEnRoute;

  const factory MapState.error(String message) = Error;
  // For request Driver
  const factory MapState.requestDriverLoading() = RequestDriverLoading;
  const factory MapState.requestDriverSuccess(
      NearestDriverResponse narestDriverResponse) = RequestDriverSuccess;
  const factory MapState.requestDriverError(ApiErrorModel apiErrorModel) =
      RequestDriverError;
// For send Request
  const factory MapState.sendRequestLoading() = SendRequestLoading;
  const factory MapState.sendRequestSuccess(
          ClientRequestOrderResponse clientRequestOrderResponse) =
      SendRequestSuccess;
  const factory MapState.sendRequestError(ApiErrorModel apiErrorModel) =
      SendRequestError;

  // For Check Enable/Disable GPS
  const factory MapState.checkGpsStatus(bool isEnabled) = CheckGpsStatus;

      // --- States for when IN an active trip ---

  // accepted: 0 - Waiting for driver acceptance
  const factory MapState.waitingForDriverAcceptance({
    required TripData tripData,
    // Maybe show source/dest markers?
    @Default({}) Set<Marker> markers,
    @Default({}) Set<Polyline> polylines,
  }) = WaitingForDriverAcceptance;

  // accepted: 1 - Driver accepted, en route to pickup
  const factory MapState.driverEnRouteToPickup({
    required TripData tripData,
    required int driverId,
    LatLng? driverLocation,
    DateTime? lastUpdateTimestamp,
    @Default(DriverOnlineStatus.unknown) DriverOnlineStatus onlineStatus,
    @Default({}) Set<Marker> markers, // Driver marker, pickup marker
    @Default({}) Set<Polyline> polylines, // Route from driver to pickup
  }) = DriverEnRouteToPickup;

  // accepted: 2 - Trip started, en route to destination
  const factory MapState.tripInProgress({
    required TripData tripData,
    required int driverId,
    LatLng? driverLocation,
    DateTime? lastUpdateTimestamp,
    @Default(DriverOnlineStatus.unknown) DriverOnlineStatus onlineStatus,
    @Default({}) Set<Marker> markers, // Driver marker, destination marker
    @Default({}) Set<Polyline> polylines, // Route from driver to destination
  }) = TripInProgress;

  // accepted: 3 - Trip cancelled (transient state, likely move to ReadyToBook)
  const factory MapState.tripLoading() = TripLoading;
  const factory MapState.tripCancelled(BaseResponse baseResponse) = TripCancelled;

  // accepted: 4 - Trip expired (transient state, likely move to ReadyToBook)
  const factory MapState.tripExpired({
    required TripData tripData,
    // Maybe show message briefly?
  }) = TripExpired;

  // Rate driver after trip
  const factory MapState.ratingDriverSuccess(
    ReviewTrainerClientResponse reviewTrainerClientResponse,
  ) = RatingDriver;
}
