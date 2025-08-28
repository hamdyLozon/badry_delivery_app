// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MapState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MapStateCopyWith<$Res> {
  factory $MapStateCopyWith(MapState value, $Res Function(MapState) then) =
      _$MapStateCopyWithImpl<$Res, MapState>;
}

/// @nodoc
class _$MapStateCopyWithImpl<$Res, $Val extends MapState>
    implements $MapStateCopyWith<$Res> {
  _$MapStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'MapState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class Initial implements MapState {
  const factory Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$CheckingTripStatusImplCopyWith<$Res> {
  factory _$$CheckingTripStatusImplCopyWith(_$CheckingTripStatusImpl value,
          $Res Function(_$CheckingTripStatusImpl) then) =
      __$$CheckingTripStatusImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CheckingTripStatusImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$CheckingTripStatusImpl>
    implements _$$CheckingTripStatusImplCopyWith<$Res> {
  __$$CheckingTripStatusImplCopyWithImpl(_$CheckingTripStatusImpl _value,
      $Res Function(_$CheckingTripStatusImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$CheckingTripStatusImpl implements CheckingTripStatus {
  const _$CheckingTripStatusImpl();

  @override
  String toString() {
    return 'MapState.checkingTripStatus()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$CheckingTripStatusImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return checkingTripStatus();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return checkingTripStatus?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (checkingTripStatus != null) {
      return checkingTripStatus();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return checkingTripStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return checkingTripStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (checkingTripStatus != null) {
      return checkingTripStatus(this);
    }
    return orElse();
  }
}

abstract class CheckingTripStatus implements MapState {
  const factory CheckingTripStatus() = _$CheckingTripStatusImpl;
}

/// @nodoc
abstract class _$$ReadyToBookImplCopyWith<$Res> {
  factory _$$ReadyToBookImplCopyWith(
          _$ReadyToBookImpl value, $Res Function(_$ReadyToBookImpl) then) =
      __$$ReadyToBookImplCopyWithImpl<$Res>;
  @useResult
  $Res call({LocationModel? initialLocation, Set<Marker> markers});

  $LocationModelCopyWith<$Res>? get initialLocation;
}

/// @nodoc
class __$$ReadyToBookImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$ReadyToBookImpl>
    implements _$$ReadyToBookImplCopyWith<$Res> {
  __$$ReadyToBookImplCopyWithImpl(
      _$ReadyToBookImpl _value, $Res Function(_$ReadyToBookImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initialLocation = freezed,
    Object? markers = null,
  }) {
    return _then(_$ReadyToBookImpl(
      initialLocation: freezed == initialLocation
          ? _value.initialLocation
          : initialLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel?,
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
    ));
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res>? get initialLocation {
    if (_value.initialLocation == null) {
      return null;
    }

    return $LocationModelCopyWith<$Res>(_value.initialLocation!, (value) {
      return _then(_value.copyWith(initialLocation: value));
    });
  }
}

/// @nodoc

class _$ReadyToBookImpl implements ReadyToBook {
  const _$ReadyToBookImpl(
      {this.initialLocation, final Set<Marker> markers = const {}})
      : _markers = markers;

  @override
  final LocationModel? initialLocation;
// User\'s current location (optional)
  final Set<Marker> _markers;
// User\'s current location (optional)
  @override
  @JsonKey()
  Set<Marker> get markers {
    if (_markers is EqualUnmodifiableSetView) return _markers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_markers);
  }

  @override
  String toString() {
    return 'MapState.readyToBook(initialLocation: $initialLocation, markers: $markers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReadyToBookImpl &&
            (identical(other.initialLocation, initialLocation) ||
                other.initialLocation == initialLocation) &&
            const DeepCollectionEquality().equals(other._markers, _markers));
  }

  @override
  int get hashCode => Object.hash(runtimeType, initialLocation,
      const DeepCollectionEquality().hash(_markers));

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReadyToBookImplCopyWith<_$ReadyToBookImpl> get copyWith =>
      __$$ReadyToBookImplCopyWithImpl<_$ReadyToBookImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return readyToBook(initialLocation, markers);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return readyToBook?.call(initialLocation, markers);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (readyToBook != null) {
      return readyToBook(initialLocation, markers);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return readyToBook(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return readyToBook?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (readyToBook != null) {
      return readyToBook(this);
    }
    return orElse();
  }
}

abstract class ReadyToBook implements MapState {
  const factory ReadyToBook(
      {final LocationModel? initialLocation,
      final Set<Marker> markers}) = _$ReadyToBookImpl;

  LocationModel? get initialLocation; // User\'s current location (optional)
  Set<Marker> get markers;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReadyToBookImplCopyWith<_$ReadyToBookImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LocationPermissionErrorImplCopyWith<$Res> {
  factory _$$LocationPermissionErrorImplCopyWith(
          _$LocationPermissionErrorImpl value,
          $Res Function(_$LocationPermissionErrorImpl) then) =
      __$$LocationPermissionErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$LocationPermissionErrorImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$LocationPermissionErrorImpl>
    implements _$$LocationPermissionErrorImplCopyWith<$Res> {
  __$$LocationPermissionErrorImplCopyWithImpl(
      _$LocationPermissionErrorImpl _value,
      $Res Function(_$LocationPermissionErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$LocationPermissionErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$LocationPermissionErrorImpl implements LocationPermissionError {
  const _$LocationPermissionErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'MapState.locationPermissionError(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationPermissionErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationPermissionErrorImplCopyWith<_$LocationPermissionErrorImpl>
      get copyWith => __$$LocationPermissionErrorImplCopyWithImpl<
          _$LocationPermissionErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return locationPermissionError(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return locationPermissionError?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (locationPermissionError != null) {
      return locationPermissionError(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return locationPermissionError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return locationPermissionError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (locationPermissionError != null) {
      return locationPermissionError(this);
    }
    return orElse();
  }
}

abstract class LocationPermissionError implements MapState {
  const factory LocationPermissionError(final String message) =
      _$LocationPermissionErrorImpl;

  String get message;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationPermissionErrorImplCopyWith<_$LocationPermissionErrorImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadingLocationImplCopyWith<$Res> {
  factory _$$LoadingLocationImplCopyWith(_$LoadingLocationImpl value,
          $Res Function(_$LoadingLocationImpl) then) =
      __$$LoadingLocationImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingLocationImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$LoadingLocationImpl>
    implements _$$LoadingLocationImplCopyWith<$Res> {
  __$$LoadingLocationImplCopyWithImpl(
      _$LoadingLocationImpl _value, $Res Function(_$LoadingLocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingLocationImpl implements LoadingLocation {
  const _$LoadingLocationImpl();

  @override
  String toString() {
    return 'MapState.loadingLocation()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingLocationImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return loadingLocation();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return loadingLocation?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (loadingLocation != null) {
      return loadingLocation();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return loadingLocation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return loadingLocation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (loadingLocation != null) {
      return loadingLocation(this);
    }
    return orElse();
  }
}

abstract class LoadingLocation implements MapState {
  const factory LoadingLocation() = _$LoadingLocationImpl;
}

/// @nodoc
abstract class _$$SourceSelectedImplCopyWith<$Res> {
  factory _$$SourceSelectedImplCopyWith(_$SourceSelectedImpl value,
          $Res Function(_$SourceSelectedImpl) then) =
      __$$SourceSelectedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {LocationModel sourceLocation,
      Set<Marker> markers,
      SearchContext searchContext,
      String searchQuery,
      List<PlacePrediction> searchResults,
      bool showSuggestions,
      bool isSearching});

  $LocationModelCopyWith<$Res> get sourceLocation;
}

/// @nodoc
class __$$SourceSelectedImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$SourceSelectedImpl>
    implements _$$SourceSelectedImplCopyWith<$Res> {
  __$$SourceSelectedImplCopyWithImpl(
      _$SourceSelectedImpl _value, $Res Function(_$SourceSelectedImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceLocation = null,
    Object? markers = null,
    Object? searchContext = null,
    Object? searchQuery = null,
    Object? searchResults = null,
    Object? showSuggestions = null,
    Object? isSearching = null,
  }) {
    return _then(_$SourceSelectedImpl(
      sourceLocation: null == sourceLocation
          ? _value.sourceLocation
          : sourceLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      searchContext: null == searchContext
          ? _value.searchContext
          : searchContext // ignore: cast_nullable_to_non_nullable
              as SearchContext,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      searchResults: null == searchResults
          ? _value._searchResults
          : searchResults // ignore: cast_nullable_to_non_nullable
              as List<PlacePrediction>,
      showSuggestions: null == showSuggestions
          ? _value.showSuggestions
          : showSuggestions // ignore: cast_nullable_to_non_nullable
              as bool,
      isSearching: null == isSearching
          ? _value.isSearching
          : isSearching // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get sourceLocation {
    return $LocationModelCopyWith<$Res>(_value.sourceLocation, (value) {
      return _then(_value.copyWith(sourceLocation: value));
    });
  }
}

/// @nodoc

class _$SourceSelectedImpl implements SourceSelected {
  const _$SourceSelectedImpl(
      {required this.sourceLocation,
      required final Set<Marker> markers,
      this.searchContext = SearchContext.source,
      this.searchQuery = '',
      final List<PlacePrediction> searchResults = const [],
      this.showSuggestions = false,
      this.isSearching = false})
      : _markers = markers,
        _searchResults = searchResults;

  @override
  final LocationModel sourceLocation;
  final Set<Marker> _markers;
  @override
  Set<Marker> get markers {
    if (_markers is EqualUnmodifiableSetView) return _markers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_markers);
  }

  @override
  @JsonKey()
  final SearchContext searchContext;
  @override
  @JsonKey()
  final String searchQuery;
  final List<PlacePrediction> _searchResults;
  @override
  @JsonKey()
  List<PlacePrediction> get searchResults {
    if (_searchResults is EqualUnmodifiableListView) return _searchResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchResults);
  }

  @override
  @JsonKey()
  final bool showSuggestions;
  @override
  @JsonKey()
  final bool isSearching;

  @override
  String toString() {
    return 'MapState.sourceSelected(sourceLocation: $sourceLocation, markers: $markers, searchContext: $searchContext, searchQuery: $searchQuery, searchResults: $searchResults, showSuggestions: $showSuggestions, isSearching: $isSearching)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SourceSelectedImpl &&
            (identical(other.sourceLocation, sourceLocation) ||
                other.sourceLocation == sourceLocation) &&
            const DeepCollectionEquality().equals(other._markers, _markers) &&
            (identical(other.searchContext, searchContext) ||
                other.searchContext == searchContext) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            const DeepCollectionEquality()
                .equals(other._searchResults, _searchResults) &&
            (identical(other.showSuggestions, showSuggestions) ||
                other.showSuggestions == showSuggestions) &&
            (identical(other.isSearching, isSearching) ||
                other.isSearching == isSearching));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      sourceLocation,
      const DeepCollectionEquality().hash(_markers),
      searchContext,
      searchQuery,
      const DeepCollectionEquality().hash(_searchResults),
      showSuggestions,
      isSearching);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SourceSelectedImplCopyWith<_$SourceSelectedImpl> get copyWith =>
      __$$SourceSelectedImplCopyWithImpl<_$SourceSelectedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return sourceSelected(sourceLocation, markers, searchContext, searchQuery,
        searchResults, showSuggestions, isSearching);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return sourceSelected?.call(sourceLocation, markers, searchContext,
        searchQuery, searchResults, showSuggestions, isSearching);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (sourceSelected != null) {
      return sourceSelected(sourceLocation, markers, searchContext, searchQuery,
          searchResults, showSuggestions, isSearching);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return sourceSelected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return sourceSelected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (sourceSelected != null) {
      return sourceSelected(this);
    }
    return orElse();
  }
}

abstract class SourceSelected implements MapState {
  const factory SourceSelected(
      {required final LocationModel sourceLocation,
      required final Set<Marker> markers,
      final SearchContext searchContext,
      final String searchQuery,
      final List<PlacePrediction> searchResults,
      final bool showSuggestions,
      final bool isSearching}) = _$SourceSelectedImpl;

  LocationModel get sourceLocation;
  Set<Marker> get markers;
  SearchContext get searchContext;
  String get searchQuery;
  List<PlacePrediction> get searchResults;
  bool get showSuggestions;
  bool get isSearching;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SourceSelectedImplCopyWith<_$SourceSelectedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectingDestinationImplCopyWith<$Res> {
  factory _$$SelectingDestinationImplCopyWith(_$SelectingDestinationImpl value,
          $Res Function(_$SelectingDestinationImpl) then) =
      __$$SelectingDestinationImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {LocationModel sourceLocation,
      Set<Marker> markers,
      SearchContext searchContext,
      String searchQuery,
      List<PlacePrediction> searchResults,
      bool showSuggestions,
      bool isSearching,
      bool isLoading});

  $LocationModelCopyWith<$Res> get sourceLocation;
}

/// @nodoc
class __$$SelectingDestinationImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$SelectingDestinationImpl>
    implements _$$SelectingDestinationImplCopyWith<$Res> {
  __$$SelectingDestinationImplCopyWithImpl(_$SelectingDestinationImpl _value,
      $Res Function(_$SelectingDestinationImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceLocation = null,
    Object? markers = null,
    Object? searchContext = null,
    Object? searchQuery = null,
    Object? searchResults = null,
    Object? showSuggestions = null,
    Object? isSearching = null,
    Object? isLoading = null,
  }) {
    return _then(_$SelectingDestinationImpl(
      sourceLocation: null == sourceLocation
          ? _value.sourceLocation
          : sourceLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      searchContext: null == searchContext
          ? _value.searchContext
          : searchContext // ignore: cast_nullable_to_non_nullable
              as SearchContext,
      searchQuery: null == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String,
      searchResults: null == searchResults
          ? _value._searchResults
          : searchResults // ignore: cast_nullable_to_non_nullable
              as List<PlacePrediction>,
      showSuggestions: null == showSuggestions
          ? _value.showSuggestions
          : showSuggestions // ignore: cast_nullable_to_non_nullable
              as bool,
      isSearching: null == isSearching
          ? _value.isSearching
          : isSearching // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get sourceLocation {
    return $LocationModelCopyWith<$Res>(_value.sourceLocation, (value) {
      return _then(_value.copyWith(sourceLocation: value));
    });
  }
}

/// @nodoc

class _$SelectingDestinationImpl implements SelectingDestination {
  const _$SelectingDestinationImpl(
      {required this.sourceLocation,
      required final Set<Marker> markers,
      this.searchContext = SearchContext.destination,
      this.searchQuery = '',
      final List<PlacePrediction> searchResults = const [],
      this.showSuggestions = false,
      this.isSearching = false,
      this.isLoading = false})
      : _markers = markers,
        _searchResults = searchResults;

  @override
  final LocationModel sourceLocation;
  final Set<Marker> _markers;
  @override
  Set<Marker> get markers {
    if (_markers is EqualUnmodifiableSetView) return _markers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_markers);
  }

  @override
  @JsonKey()
  final SearchContext searchContext;
  @override
  @JsonKey()
  final String searchQuery;
  final List<PlacePrediction> _searchResults;
  @override
  @JsonKey()
  List<PlacePrediction> get searchResults {
    if (_searchResults is EqualUnmodifiableListView) return _searchResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchResults);
  }

  @override
  @JsonKey()
  final bool showSuggestions;
  @override
  @JsonKey()
  final bool isSearching;
// Keep isLoading for potential future use within this state
  @override
  @JsonKey()
  final bool isLoading;

  @override
  String toString() {
    return 'MapState.selectingDestination(sourceLocation: $sourceLocation, markers: $markers, searchContext: $searchContext, searchQuery: $searchQuery, searchResults: $searchResults, showSuggestions: $showSuggestions, isSearching: $isSearching, isLoading: $isLoading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectingDestinationImpl &&
            (identical(other.sourceLocation, sourceLocation) ||
                other.sourceLocation == sourceLocation) &&
            const DeepCollectionEquality().equals(other._markers, _markers) &&
            (identical(other.searchContext, searchContext) ||
                other.searchContext == searchContext) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            const DeepCollectionEquality()
                .equals(other._searchResults, _searchResults) &&
            (identical(other.showSuggestions, showSuggestions) ||
                other.showSuggestions == showSuggestions) &&
            (identical(other.isSearching, isSearching) ||
                other.isSearching == isSearching) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      sourceLocation,
      const DeepCollectionEquality().hash(_markers),
      searchContext,
      searchQuery,
      const DeepCollectionEquality().hash(_searchResults),
      showSuggestions,
      isSearching,
      isLoading);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectingDestinationImplCopyWith<_$SelectingDestinationImpl>
      get copyWith =>
          __$$SelectingDestinationImplCopyWithImpl<_$SelectingDestinationImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return selectingDestination(sourceLocation, markers, searchContext,
        searchQuery, searchResults, showSuggestions, isSearching, isLoading);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return selectingDestination?.call(sourceLocation, markers, searchContext,
        searchQuery, searchResults, showSuggestions, isSearching, isLoading);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (selectingDestination != null) {
      return selectingDestination(sourceLocation, markers, searchContext,
          searchQuery, searchResults, showSuggestions, isSearching, isLoading);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return selectingDestination(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return selectingDestination?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (selectingDestination != null) {
      return selectingDestination(this);
    }
    return orElse();
  }
}

abstract class SelectingDestination implements MapState {
  const factory SelectingDestination(
      {required final LocationModel sourceLocation,
      required final Set<Marker> markers,
      final SearchContext searchContext,
      final String searchQuery,
      final List<PlacePrediction> searchResults,
      final bool showSuggestions,
      final bool isSearching,
      final bool isLoading}) = _$SelectingDestinationImpl;

  LocationModel get sourceLocation;
  Set<Marker> get markers;
  SearchContext get searchContext;
  String get searchQuery;
  List<PlacePrediction> get searchResults;
  bool get showSuggestions;
  bool
      get isSearching; // Keep isLoading for potential future use within this state
  bool get isLoading;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectingDestinationImplCopyWith<_$SelectingDestinationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DestinationSelectedImplCopyWith<$Res> {
  factory _$$DestinationSelectedImplCopyWith(_$DestinationSelectedImpl value,
          $Res Function(_$DestinationSelectedImpl) then) =
      __$$DestinationSelectedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {LocationModel sourceLocation,
      LocationModel destinationLocation,
      Set<Marker> markers,
      SearchContext searchContext,
      bool isCalculatingRoute});

  $LocationModelCopyWith<$Res> get sourceLocation;
  $LocationModelCopyWith<$Res> get destinationLocation;
}

/// @nodoc
class __$$DestinationSelectedImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$DestinationSelectedImpl>
    implements _$$DestinationSelectedImplCopyWith<$Res> {
  __$$DestinationSelectedImplCopyWithImpl(_$DestinationSelectedImpl _value,
      $Res Function(_$DestinationSelectedImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceLocation = null,
    Object? destinationLocation = null,
    Object? markers = null,
    Object? searchContext = null,
    Object? isCalculatingRoute = null,
  }) {
    return _then(_$DestinationSelectedImpl(
      sourceLocation: null == sourceLocation
          ? _value.sourceLocation
          : sourceLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      destinationLocation: null == destinationLocation
          ? _value.destinationLocation
          : destinationLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      searchContext: null == searchContext
          ? _value.searchContext
          : searchContext // ignore: cast_nullable_to_non_nullable
              as SearchContext,
      isCalculatingRoute: null == isCalculatingRoute
          ? _value.isCalculatingRoute
          : isCalculatingRoute // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get sourceLocation {
    return $LocationModelCopyWith<$Res>(_value.sourceLocation, (value) {
      return _then(_value.copyWith(sourceLocation: value));
    });
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get destinationLocation {
    return $LocationModelCopyWith<$Res>(_value.destinationLocation, (value) {
      return _then(_value.copyWith(destinationLocation: value));
    });
  }
}

/// @nodoc

class _$DestinationSelectedImpl implements DestinationSelected {
  const _$DestinationSelectedImpl(
      {required this.sourceLocation,
      required this.destinationLocation,
      required final Set<Marker> markers,
      this.searchContext = SearchContext.destination,
      this.isCalculatingRoute = false})
      : _markers = markers;

  @override
  final LocationModel sourceLocation;
  @override
  final LocationModel destinationLocation;
  final Set<Marker> _markers;
  @override
  Set<Marker> get markers {
    if (_markers is EqualUnmodifiableSetView) return _markers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_markers);
  }

  @override
  @JsonKey()
  final SearchContext searchContext;
// Context might still be relevant
  @override
  @JsonKey()
  final bool isCalculatingRoute;

  @override
  String toString() {
    return 'MapState.destinationSelected(sourceLocation: $sourceLocation, destinationLocation: $destinationLocation, markers: $markers, searchContext: $searchContext, isCalculatingRoute: $isCalculatingRoute)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DestinationSelectedImpl &&
            (identical(other.sourceLocation, sourceLocation) ||
                other.sourceLocation == sourceLocation) &&
            (identical(other.destinationLocation, destinationLocation) ||
                other.destinationLocation == destinationLocation) &&
            const DeepCollectionEquality().equals(other._markers, _markers) &&
            (identical(other.searchContext, searchContext) ||
                other.searchContext == searchContext) &&
            (identical(other.isCalculatingRoute, isCalculatingRoute) ||
                other.isCalculatingRoute == isCalculatingRoute));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      sourceLocation,
      destinationLocation,
      const DeepCollectionEquality().hash(_markers),
      searchContext,
      isCalculatingRoute);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DestinationSelectedImplCopyWith<_$DestinationSelectedImpl> get copyWith =>
      __$$DestinationSelectedImplCopyWithImpl<_$DestinationSelectedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return destinationSelected(sourceLocation, destinationLocation, markers,
        searchContext, isCalculatingRoute);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return destinationSelected?.call(sourceLocation, destinationLocation,
        markers, searchContext, isCalculatingRoute);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (destinationSelected != null) {
      return destinationSelected(sourceLocation, destinationLocation, markers,
          searchContext, isCalculatingRoute);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return destinationSelected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return destinationSelected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (destinationSelected != null) {
      return destinationSelected(this);
    }
    return orElse();
  }
}

abstract class DestinationSelected implements MapState {
  const factory DestinationSelected(
      {required final LocationModel sourceLocation,
      required final LocationModel destinationLocation,
      required final Set<Marker> markers,
      final SearchContext searchContext,
      final bool isCalculatingRoute}) = _$DestinationSelectedImpl;

  LocationModel get sourceLocation;
  LocationModel get destinationLocation;
  Set<Marker> get markers;
  SearchContext get searchContext; // Context might still be relevant
  bool get isCalculatingRoute;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DestinationSelectedImplCopyWith<_$DestinationSelectedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RouteCalculatedImplCopyWith<$Res> {
  factory _$$RouteCalculatedImplCopyWith(_$RouteCalculatedImpl value,
          $Res Function(_$RouteCalculatedImpl) then) =
      __$$RouteCalculatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {LocationModel sourceLocation,
      LocationModel destinationLocation,
      Set<Marker> markers,
      Set<Polyline> polylines,
      SearchContext searchContext});

  $LocationModelCopyWith<$Res> get sourceLocation;
  $LocationModelCopyWith<$Res> get destinationLocation;
}

/// @nodoc
class __$$RouteCalculatedImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$RouteCalculatedImpl>
    implements _$$RouteCalculatedImplCopyWith<$Res> {
  __$$RouteCalculatedImplCopyWithImpl(
      _$RouteCalculatedImpl _value, $Res Function(_$RouteCalculatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceLocation = null,
    Object? destinationLocation = null,
    Object? markers = null,
    Object? polylines = null,
    Object? searchContext = null,
  }) {
    return _then(_$RouteCalculatedImpl(
      sourceLocation: null == sourceLocation
          ? _value.sourceLocation
          : sourceLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      destinationLocation: null == destinationLocation
          ? _value.destinationLocation
          : destinationLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      polylines: null == polylines
          ? _value._polylines
          : polylines // ignore: cast_nullable_to_non_nullable
              as Set<Polyline>,
      searchContext: null == searchContext
          ? _value.searchContext
          : searchContext // ignore: cast_nullable_to_non_nullable
              as SearchContext,
    ));
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get sourceLocation {
    return $LocationModelCopyWith<$Res>(_value.sourceLocation, (value) {
      return _then(_value.copyWith(sourceLocation: value));
    });
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get destinationLocation {
    return $LocationModelCopyWith<$Res>(_value.destinationLocation, (value) {
      return _then(_value.copyWith(destinationLocation: value));
    });
  }
}

/// @nodoc

class _$RouteCalculatedImpl implements RouteCalculated {
  const _$RouteCalculatedImpl(
      {required this.sourceLocation,
      required this.destinationLocation,
      required final Set<Marker> markers,
      required final Set<Polyline> polylines,
      this.searchContext = SearchContext.destination})
      : _markers = markers,
        _polylines = polylines;

  @override
  final LocationModel sourceLocation;
  @override
  final LocationModel destinationLocation;
  final Set<Marker> _markers;
  @override
  Set<Marker> get markers {
    if (_markers is EqualUnmodifiableSetView) return _markers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_markers);
  }

  final Set<Polyline> _polylines;
  @override
  Set<Polyline> get polylines {
    if (_polylines is EqualUnmodifiableSetView) return _polylines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_polylines);
  }

  @override
  @JsonKey()
  final SearchContext searchContext;

  @override
  String toString() {
    return 'MapState.routeCalculated(sourceLocation: $sourceLocation, destinationLocation: $destinationLocation, markers: $markers, polylines: $polylines, searchContext: $searchContext)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RouteCalculatedImpl &&
            (identical(other.sourceLocation, sourceLocation) ||
                other.sourceLocation == sourceLocation) &&
            (identical(other.destinationLocation, destinationLocation) ||
                other.destinationLocation == destinationLocation) &&
            const DeepCollectionEquality().equals(other._markers, _markers) &&
            const DeepCollectionEquality()
                .equals(other._polylines, _polylines) &&
            (identical(other.searchContext, searchContext) ||
                other.searchContext == searchContext));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      sourceLocation,
      destinationLocation,
      const DeepCollectionEquality().hash(_markers),
      const DeepCollectionEquality().hash(_polylines),
      searchContext);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RouteCalculatedImplCopyWith<_$RouteCalculatedImpl> get copyWith =>
      __$$RouteCalculatedImplCopyWithImpl<_$RouteCalculatedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return routeCalculated(
        sourceLocation, destinationLocation, markers, polylines, searchContext);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return routeCalculated?.call(
        sourceLocation, destinationLocation, markers, polylines, searchContext);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (routeCalculated != null) {
      return routeCalculated(sourceLocation, destinationLocation, markers,
          polylines, searchContext);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return routeCalculated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return routeCalculated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (routeCalculated != null) {
      return routeCalculated(this);
    }
    return orElse();
  }
}

abstract class RouteCalculated implements MapState {
  const factory RouteCalculated(
      {required final LocationModel sourceLocation,
      required final LocationModel destinationLocation,
      required final Set<Marker> markers,
      required final Set<Polyline> polylines,
      final SearchContext searchContext}) = _$RouteCalculatedImpl;

  LocationModel get sourceLocation;
  LocationModel get destinationLocation;
  Set<Marker> get markers;
  Set<Polyline> get polylines;
  SearchContext get searchContext;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RouteCalculatedImplCopyWith<_$RouteCalculatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DriverEnRouteImplCopyWith<$Res> {
  factory _$$DriverEnRouteImplCopyWith(
          _$DriverEnRouteImpl value, $Res Function(_$DriverEnRouteImpl) then) =
      __$$DriverEnRouteImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {LocationModel sourceLocation,
      DriverModel driver,
      LocationModel driverLocation,
      Set<Marker> markers,
      Set<Polyline> polylines,
      String? eta});

  $LocationModelCopyWith<$Res> get sourceLocation;
  $DriverModelCopyWith<$Res> get driver;
  $LocationModelCopyWith<$Res> get driverLocation;
}

/// @nodoc
class __$$DriverEnRouteImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$DriverEnRouteImpl>
    implements _$$DriverEnRouteImplCopyWith<$Res> {
  __$$DriverEnRouteImplCopyWithImpl(
      _$DriverEnRouteImpl _value, $Res Function(_$DriverEnRouteImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceLocation = null,
    Object? driver = null,
    Object? driverLocation = null,
    Object? markers = null,
    Object? polylines = null,
    Object? eta = freezed,
  }) {
    return _then(_$DriverEnRouteImpl(
      sourceLocation: null == sourceLocation
          ? _value.sourceLocation
          : sourceLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      driver: null == driver
          ? _value.driver
          : driver // ignore: cast_nullable_to_non_nullable
              as DriverModel,
      driverLocation: null == driverLocation
          ? _value.driverLocation
          : driverLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      polylines: null == polylines
          ? _value._polylines
          : polylines // ignore: cast_nullable_to_non_nullable
              as Set<Polyline>,
      eta: freezed == eta
          ? _value.eta
          : eta // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get sourceLocation {
    return $LocationModelCopyWith<$Res>(_value.sourceLocation, (value) {
      return _then(_value.copyWith(sourceLocation: value));
    });
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DriverModelCopyWith<$Res> get driver {
    return $DriverModelCopyWith<$Res>(_value.driver, (value) {
      return _then(_value.copyWith(driver: value));
    });
  }

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get driverLocation {
    return $LocationModelCopyWith<$Res>(_value.driverLocation, (value) {
      return _then(_value.copyWith(driverLocation: value));
    });
  }
}

/// @nodoc

class _$DriverEnRouteImpl implements DriverEnRoute {
  const _$DriverEnRouteImpl(
      {required this.sourceLocation,
      required this.driver,
      required this.driverLocation,
      required final Set<Marker> markers,
      required final Set<Polyline> polylines,
      this.eta})
      : _markers = markers,
        _polylines = polylines;

  @override
  final LocationModel sourceLocation;
// User's pickup location
  @override
  final DriverModel driver;
  @override
  final LocationModel driverLocation;
// Driver's current location
  final Set<Marker> _markers;
// Driver's current location
  @override
  Set<Marker> get markers {
    if (_markers is EqualUnmodifiableSetView) return _markers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_markers);
  }

// Includes pickup and driver markers
  final Set<Polyline> _polylines;
// Includes pickup and driver markers
  @override
  Set<Polyline> get polylines {
    if (_polylines is EqualUnmodifiableSetView) return _polylines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_polylines);
  }

// Route from driver to pickup
  @override
  final String? eta;

  @override
  String toString() {
    return 'MapState.driverEnRoute(sourceLocation: $sourceLocation, driver: $driver, driverLocation: $driverLocation, markers: $markers, polylines: $polylines, eta: $eta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverEnRouteImpl &&
            (identical(other.sourceLocation, sourceLocation) ||
                other.sourceLocation == sourceLocation) &&
            (identical(other.driver, driver) || other.driver == driver) &&
            (identical(other.driverLocation, driverLocation) ||
                other.driverLocation == driverLocation) &&
            const DeepCollectionEquality().equals(other._markers, _markers) &&
            const DeepCollectionEquality()
                .equals(other._polylines, _polylines) &&
            (identical(other.eta, eta) || other.eta == eta));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      sourceLocation,
      driver,
      driverLocation,
      const DeepCollectionEquality().hash(_markers),
      const DeepCollectionEquality().hash(_polylines),
      eta);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverEnRouteImplCopyWith<_$DriverEnRouteImpl> get copyWith =>
      __$$DriverEnRouteImplCopyWithImpl<_$DriverEnRouteImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return driverEnRoute(
        sourceLocation, driver, driverLocation, markers, polylines, eta);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return driverEnRoute?.call(
        sourceLocation, driver, driverLocation, markers, polylines, eta);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (driverEnRoute != null) {
      return driverEnRoute(
          sourceLocation, driver, driverLocation, markers, polylines, eta);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return driverEnRoute(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return driverEnRoute?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (driverEnRoute != null) {
      return driverEnRoute(this);
    }
    return orElse();
  }
}

abstract class DriverEnRoute implements MapState {
  const factory DriverEnRoute(
      {required final LocationModel sourceLocation,
      required final DriverModel driver,
      required final LocationModel driverLocation,
      required final Set<Marker> markers,
      required final Set<Polyline> polylines,
      final String? eta}) = _$DriverEnRouteImpl;

  LocationModel get sourceLocation; // User's pickup location
  DriverModel get driver;
  LocationModel get driverLocation; // Driver's current location
  Set<Marker> get markers; // Includes pickup and driver markers
  Set<Polyline> get polylines; // Route from driver to pickup
  String? get eta;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverEnRouteImplCopyWith<_$DriverEnRouteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ErrorImpl implements Error {
  const _$ErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'MapState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class Error implements MapState {
  const factory Error(final String message) = _$ErrorImpl;

  String get message;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RequestDriverLoadingImplCopyWith<$Res> {
  factory _$$RequestDriverLoadingImplCopyWith(_$RequestDriverLoadingImpl value,
          $Res Function(_$RequestDriverLoadingImpl) then) =
      __$$RequestDriverLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RequestDriverLoadingImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$RequestDriverLoadingImpl>
    implements _$$RequestDriverLoadingImplCopyWith<$Res> {
  __$$RequestDriverLoadingImplCopyWithImpl(_$RequestDriverLoadingImpl _value,
      $Res Function(_$RequestDriverLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RequestDriverLoadingImpl implements RequestDriverLoading {
  const _$RequestDriverLoadingImpl();

  @override
  String toString() {
    return 'MapState.requestDriverLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequestDriverLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return requestDriverLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return requestDriverLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (requestDriverLoading != null) {
      return requestDriverLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return requestDriverLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return requestDriverLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (requestDriverLoading != null) {
      return requestDriverLoading(this);
    }
    return orElse();
  }
}

abstract class RequestDriverLoading implements MapState {
  const factory RequestDriverLoading() = _$RequestDriverLoadingImpl;
}

/// @nodoc
abstract class _$$RequestDriverSuccessImplCopyWith<$Res> {
  factory _$$RequestDriverSuccessImplCopyWith(_$RequestDriverSuccessImpl value,
          $Res Function(_$RequestDriverSuccessImpl) then) =
      __$$RequestDriverSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({NearestDriverResponse narestDriverResponse});
}

/// @nodoc
class __$$RequestDriverSuccessImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$RequestDriverSuccessImpl>
    implements _$$RequestDriverSuccessImplCopyWith<$Res> {
  __$$RequestDriverSuccessImplCopyWithImpl(_$RequestDriverSuccessImpl _value,
      $Res Function(_$RequestDriverSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? narestDriverResponse = null,
  }) {
    return _then(_$RequestDriverSuccessImpl(
      null == narestDriverResponse
          ? _value.narestDriverResponse
          : narestDriverResponse // ignore: cast_nullable_to_non_nullable
              as NearestDriverResponse,
    ));
  }
}

/// @nodoc

class _$RequestDriverSuccessImpl implements RequestDriverSuccess {
  const _$RequestDriverSuccessImpl(this.narestDriverResponse);

  @override
  final NearestDriverResponse narestDriverResponse;

  @override
  String toString() {
    return 'MapState.requestDriverSuccess(narestDriverResponse: $narestDriverResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequestDriverSuccessImpl &&
            (identical(other.narestDriverResponse, narestDriverResponse) ||
                other.narestDriverResponse == narestDriverResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, narestDriverResponse);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RequestDriverSuccessImplCopyWith<_$RequestDriverSuccessImpl>
      get copyWith =>
          __$$RequestDriverSuccessImplCopyWithImpl<_$RequestDriverSuccessImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return requestDriverSuccess(narestDriverResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return requestDriverSuccess?.call(narestDriverResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (requestDriverSuccess != null) {
      return requestDriverSuccess(narestDriverResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return requestDriverSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return requestDriverSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (requestDriverSuccess != null) {
      return requestDriverSuccess(this);
    }
    return orElse();
  }
}

abstract class RequestDriverSuccess implements MapState {
  const factory RequestDriverSuccess(
          final NearestDriverResponse narestDriverResponse) =
      _$RequestDriverSuccessImpl;

  NearestDriverResponse get narestDriverResponse;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RequestDriverSuccessImplCopyWith<_$RequestDriverSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RequestDriverErrorImplCopyWith<$Res> {
  factory _$$RequestDriverErrorImplCopyWith(_$RequestDriverErrorImpl value,
          $Res Function(_$RequestDriverErrorImpl) then) =
      __$$RequestDriverErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ApiErrorModel apiErrorModel});
}

/// @nodoc
class __$$RequestDriverErrorImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$RequestDriverErrorImpl>
    implements _$$RequestDriverErrorImplCopyWith<$Res> {
  __$$RequestDriverErrorImplCopyWithImpl(_$RequestDriverErrorImpl _value,
      $Res Function(_$RequestDriverErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiErrorModel = null,
  }) {
    return _then(_$RequestDriverErrorImpl(
      null == apiErrorModel
          ? _value.apiErrorModel
          : apiErrorModel // ignore: cast_nullable_to_non_nullable
              as ApiErrorModel,
    ));
  }
}

/// @nodoc

class _$RequestDriverErrorImpl implements RequestDriverError {
  const _$RequestDriverErrorImpl(this.apiErrorModel);

  @override
  final ApiErrorModel apiErrorModel;

  @override
  String toString() {
    return 'MapState.requestDriverError(apiErrorModel: $apiErrorModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequestDriverErrorImpl &&
            (identical(other.apiErrorModel, apiErrorModel) ||
                other.apiErrorModel == apiErrorModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, apiErrorModel);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RequestDriverErrorImplCopyWith<_$RequestDriverErrorImpl> get copyWith =>
      __$$RequestDriverErrorImplCopyWithImpl<_$RequestDriverErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return requestDriverError(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return requestDriverError?.call(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (requestDriverError != null) {
      return requestDriverError(apiErrorModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return requestDriverError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return requestDriverError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (requestDriverError != null) {
      return requestDriverError(this);
    }
    return orElse();
  }
}

abstract class RequestDriverError implements MapState {
  const factory RequestDriverError(final ApiErrorModel apiErrorModel) =
      _$RequestDriverErrorImpl;

  ApiErrorModel get apiErrorModel;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RequestDriverErrorImplCopyWith<_$RequestDriverErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SendRequestLoadingImplCopyWith<$Res> {
  factory _$$SendRequestLoadingImplCopyWith(_$SendRequestLoadingImpl value,
          $Res Function(_$SendRequestLoadingImpl) then) =
      __$$SendRequestLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SendRequestLoadingImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$SendRequestLoadingImpl>
    implements _$$SendRequestLoadingImplCopyWith<$Res> {
  __$$SendRequestLoadingImplCopyWithImpl(_$SendRequestLoadingImpl _value,
      $Res Function(_$SendRequestLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SendRequestLoadingImpl implements SendRequestLoading {
  const _$SendRequestLoadingImpl();

  @override
  String toString() {
    return 'MapState.sendRequestLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SendRequestLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return sendRequestLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return sendRequestLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (sendRequestLoading != null) {
      return sendRequestLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return sendRequestLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return sendRequestLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (sendRequestLoading != null) {
      return sendRequestLoading(this);
    }
    return orElse();
  }
}

abstract class SendRequestLoading implements MapState {
  const factory SendRequestLoading() = _$SendRequestLoadingImpl;
}

/// @nodoc
abstract class _$$SendRequestSuccessImplCopyWith<$Res> {
  factory _$$SendRequestSuccessImplCopyWith(_$SendRequestSuccessImpl value,
          $Res Function(_$SendRequestSuccessImpl) then) =
      __$$SendRequestSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ClientRequestOrderResponse clientRequestOrderResponse});
}

/// @nodoc
class __$$SendRequestSuccessImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$SendRequestSuccessImpl>
    implements _$$SendRequestSuccessImplCopyWith<$Res> {
  __$$SendRequestSuccessImplCopyWithImpl(_$SendRequestSuccessImpl _value,
      $Res Function(_$SendRequestSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? clientRequestOrderResponse = null,
  }) {
    return _then(_$SendRequestSuccessImpl(
      null == clientRequestOrderResponse
          ? _value.clientRequestOrderResponse
          : clientRequestOrderResponse // ignore: cast_nullable_to_non_nullable
              as ClientRequestOrderResponse,
    ));
  }
}

/// @nodoc

class _$SendRequestSuccessImpl implements SendRequestSuccess {
  const _$SendRequestSuccessImpl(this.clientRequestOrderResponse);

  @override
  final ClientRequestOrderResponse clientRequestOrderResponse;

  @override
  String toString() {
    return 'MapState.sendRequestSuccess(clientRequestOrderResponse: $clientRequestOrderResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendRequestSuccessImpl &&
            (identical(other.clientRequestOrderResponse,
                    clientRequestOrderResponse) ||
                other.clientRequestOrderResponse ==
                    clientRequestOrderResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, clientRequestOrderResponse);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendRequestSuccessImplCopyWith<_$SendRequestSuccessImpl> get copyWith =>
      __$$SendRequestSuccessImplCopyWithImpl<_$SendRequestSuccessImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return sendRequestSuccess(clientRequestOrderResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return sendRequestSuccess?.call(clientRequestOrderResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (sendRequestSuccess != null) {
      return sendRequestSuccess(clientRequestOrderResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return sendRequestSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return sendRequestSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (sendRequestSuccess != null) {
      return sendRequestSuccess(this);
    }
    return orElse();
  }
}

abstract class SendRequestSuccess implements MapState {
  const factory SendRequestSuccess(
          final ClientRequestOrderResponse clientRequestOrderResponse) =
      _$SendRequestSuccessImpl;

  ClientRequestOrderResponse get clientRequestOrderResponse;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendRequestSuccessImplCopyWith<_$SendRequestSuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SendRequestErrorImplCopyWith<$Res> {
  factory _$$SendRequestErrorImplCopyWith(_$SendRequestErrorImpl value,
          $Res Function(_$SendRequestErrorImpl) then) =
      __$$SendRequestErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ApiErrorModel apiErrorModel});
}

/// @nodoc
class __$$SendRequestErrorImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$SendRequestErrorImpl>
    implements _$$SendRequestErrorImplCopyWith<$Res> {
  __$$SendRequestErrorImplCopyWithImpl(_$SendRequestErrorImpl _value,
      $Res Function(_$SendRequestErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiErrorModel = null,
  }) {
    return _then(_$SendRequestErrorImpl(
      null == apiErrorModel
          ? _value.apiErrorModel
          : apiErrorModel // ignore: cast_nullable_to_non_nullable
              as ApiErrorModel,
    ));
  }
}

/// @nodoc

class _$SendRequestErrorImpl implements SendRequestError {
  const _$SendRequestErrorImpl(this.apiErrorModel);

  @override
  final ApiErrorModel apiErrorModel;

  @override
  String toString() {
    return 'MapState.sendRequestError(apiErrorModel: $apiErrorModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendRequestErrorImpl &&
            (identical(other.apiErrorModel, apiErrorModel) ||
                other.apiErrorModel == apiErrorModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, apiErrorModel);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendRequestErrorImplCopyWith<_$SendRequestErrorImpl> get copyWith =>
      __$$SendRequestErrorImplCopyWithImpl<_$SendRequestErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return sendRequestError(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return sendRequestError?.call(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (sendRequestError != null) {
      return sendRequestError(apiErrorModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return sendRequestError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return sendRequestError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (sendRequestError != null) {
      return sendRequestError(this);
    }
    return orElse();
  }
}

abstract class SendRequestError implements MapState {
  const factory SendRequestError(final ApiErrorModel apiErrorModel) =
      _$SendRequestErrorImpl;

  ApiErrorModel get apiErrorModel;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendRequestErrorImplCopyWith<_$SendRequestErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CheckGpsStatusImplCopyWith<$Res> {
  factory _$$CheckGpsStatusImplCopyWith(_$CheckGpsStatusImpl value,
          $Res Function(_$CheckGpsStatusImpl) then) =
      __$$CheckGpsStatusImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool isEnabled});
}

/// @nodoc
class __$$CheckGpsStatusImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$CheckGpsStatusImpl>
    implements _$$CheckGpsStatusImplCopyWith<$Res> {
  __$$CheckGpsStatusImplCopyWithImpl(
      _$CheckGpsStatusImpl _value, $Res Function(_$CheckGpsStatusImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isEnabled = null,
  }) {
    return _then(_$CheckGpsStatusImpl(
      null == isEnabled
          ? _value.isEnabled
          : isEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$CheckGpsStatusImpl implements CheckGpsStatus {
  const _$CheckGpsStatusImpl(this.isEnabled);

  @override
  final bool isEnabled;

  @override
  String toString() {
    return 'MapState.checkGpsStatus(isEnabled: $isEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckGpsStatusImpl &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isEnabled);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckGpsStatusImplCopyWith<_$CheckGpsStatusImpl> get copyWith =>
      __$$CheckGpsStatusImplCopyWithImpl<_$CheckGpsStatusImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return checkGpsStatus(isEnabled);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return checkGpsStatus?.call(isEnabled);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (checkGpsStatus != null) {
      return checkGpsStatus(isEnabled);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return checkGpsStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return checkGpsStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (checkGpsStatus != null) {
      return checkGpsStatus(this);
    }
    return orElse();
  }
}

abstract class CheckGpsStatus implements MapState {
  const factory CheckGpsStatus(final bool isEnabled) = _$CheckGpsStatusImpl;

  bool get isEnabled;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckGpsStatusImplCopyWith<_$CheckGpsStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WaitingForDriverAcceptanceImplCopyWith<$Res> {
  factory _$$WaitingForDriverAcceptanceImplCopyWith(
          _$WaitingForDriverAcceptanceImpl value,
          $Res Function(_$WaitingForDriverAcceptanceImpl) then) =
      __$$WaitingForDriverAcceptanceImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TripData tripData, Set<Marker> markers, Set<Polyline> polylines});
}

/// @nodoc
class __$$WaitingForDriverAcceptanceImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$WaitingForDriverAcceptanceImpl>
    implements _$$WaitingForDriverAcceptanceImplCopyWith<$Res> {
  __$$WaitingForDriverAcceptanceImplCopyWithImpl(
      _$WaitingForDriverAcceptanceImpl _value,
      $Res Function(_$WaitingForDriverAcceptanceImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tripData = null,
    Object? markers = null,
    Object? polylines = null,
  }) {
    return _then(_$WaitingForDriverAcceptanceImpl(
      tripData: null == tripData
          ? _value.tripData
          : tripData // ignore: cast_nullable_to_non_nullable
              as TripData,
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      polylines: null == polylines
          ? _value._polylines
          : polylines // ignore: cast_nullable_to_non_nullable
              as Set<Polyline>,
    ));
  }
}

/// @nodoc

class _$WaitingForDriverAcceptanceImpl implements WaitingForDriverAcceptance {
  const _$WaitingForDriverAcceptanceImpl(
      {required this.tripData,
      final Set<Marker> markers = const {},
      final Set<Polyline> polylines = const {}})
      : _markers = markers,
        _polylines = polylines;

  @override
  final TripData tripData;
// Maybe show source/dest markers?
  final Set<Marker> _markers;
// Maybe show source/dest markers?
  @override
  @JsonKey()
  Set<Marker> get markers {
    if (_markers is EqualUnmodifiableSetView) return _markers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_markers);
  }

  final Set<Polyline> _polylines;
  @override
  @JsonKey()
  Set<Polyline> get polylines {
    if (_polylines is EqualUnmodifiableSetView) return _polylines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_polylines);
  }

  @override
  String toString() {
    return 'MapState.waitingForDriverAcceptance(tripData: $tripData, markers: $markers, polylines: $polylines)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WaitingForDriverAcceptanceImpl &&
            (identical(other.tripData, tripData) ||
                other.tripData == tripData) &&
            const DeepCollectionEquality().equals(other._markers, _markers) &&
            const DeepCollectionEquality()
                .equals(other._polylines, _polylines));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      tripData,
      const DeepCollectionEquality().hash(_markers),
      const DeepCollectionEquality().hash(_polylines));

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WaitingForDriverAcceptanceImplCopyWith<_$WaitingForDriverAcceptanceImpl>
      get copyWith => __$$WaitingForDriverAcceptanceImplCopyWithImpl<
          _$WaitingForDriverAcceptanceImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return waitingForDriverAcceptance(tripData, markers, polylines);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return waitingForDriverAcceptance?.call(tripData, markers, polylines);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (waitingForDriverAcceptance != null) {
      return waitingForDriverAcceptance(tripData, markers, polylines);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return waitingForDriverAcceptance(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return waitingForDriverAcceptance?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (waitingForDriverAcceptance != null) {
      return waitingForDriverAcceptance(this);
    }
    return orElse();
  }
}

abstract class WaitingForDriverAcceptance implements MapState {
  const factory WaitingForDriverAcceptance(
      {required final TripData tripData,
      final Set<Marker> markers,
      final Set<Polyline> polylines}) = _$WaitingForDriverAcceptanceImpl;

  TripData get tripData; // Maybe show source/dest markers?
  Set<Marker> get markers;
  Set<Polyline> get polylines;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WaitingForDriverAcceptanceImplCopyWith<_$WaitingForDriverAcceptanceImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DriverEnRouteToPickupImplCopyWith<$Res> {
  factory _$$DriverEnRouteToPickupImplCopyWith(
          _$DriverEnRouteToPickupImpl value,
          $Res Function(_$DriverEnRouteToPickupImpl) then) =
      __$$DriverEnRouteToPickupImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {TripData tripData,
      int driverId,
      LatLng? driverLocation,
      DateTime? lastUpdateTimestamp,
      DriverOnlineStatus onlineStatus,
      Set<Marker> markers,
      Set<Polyline> polylines});
}

/// @nodoc
class __$$DriverEnRouteToPickupImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$DriverEnRouteToPickupImpl>
    implements _$$DriverEnRouteToPickupImplCopyWith<$Res> {
  __$$DriverEnRouteToPickupImplCopyWithImpl(_$DriverEnRouteToPickupImpl _value,
      $Res Function(_$DriverEnRouteToPickupImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tripData = null,
    Object? driverId = null,
    Object? driverLocation = freezed,
    Object? lastUpdateTimestamp = freezed,
    Object? onlineStatus = null,
    Object? markers = null,
    Object? polylines = null,
  }) {
    return _then(_$DriverEnRouteToPickupImpl(
      tripData: null == tripData
          ? _value.tripData
          : tripData // ignore: cast_nullable_to_non_nullable
              as TripData,
      driverId: null == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as int,
      driverLocation: freezed == driverLocation
          ? _value.driverLocation
          : driverLocation // ignore: cast_nullable_to_non_nullable
              as LatLng?,
      lastUpdateTimestamp: freezed == lastUpdateTimestamp
          ? _value.lastUpdateTimestamp
          : lastUpdateTimestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      onlineStatus: null == onlineStatus
          ? _value.onlineStatus
          : onlineStatus // ignore: cast_nullable_to_non_nullable
              as DriverOnlineStatus,
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      polylines: null == polylines
          ? _value._polylines
          : polylines // ignore: cast_nullable_to_non_nullable
              as Set<Polyline>,
    ));
  }
}

/// @nodoc

class _$DriverEnRouteToPickupImpl implements DriverEnRouteToPickup {
  const _$DriverEnRouteToPickupImpl(
      {required this.tripData,
      required this.driverId,
      this.driverLocation,
      this.lastUpdateTimestamp,
      this.onlineStatus = DriverOnlineStatus.unknown,
      final Set<Marker> markers = const {},
      final Set<Polyline> polylines = const {}})
      : _markers = markers,
        _polylines = polylines;

  @override
  final TripData tripData;
  @override
  final int driverId;
  @override
  final LatLng? driverLocation;
  @override
  final DateTime? lastUpdateTimestamp;
  @override
  @JsonKey()
  final DriverOnlineStatus onlineStatus;
  final Set<Marker> _markers;
  @override
  @JsonKey()
  Set<Marker> get markers {
    if (_markers is EqualUnmodifiableSetView) return _markers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_markers);
  }

// Driver marker, pickup marker
  final Set<Polyline> _polylines;
// Driver marker, pickup marker
  @override
  @JsonKey()
  Set<Polyline> get polylines {
    if (_polylines is EqualUnmodifiableSetView) return _polylines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_polylines);
  }

  @override
  String toString() {
    return 'MapState.driverEnRouteToPickup(tripData: $tripData, driverId: $driverId, driverLocation: $driverLocation, lastUpdateTimestamp: $lastUpdateTimestamp, onlineStatus: $onlineStatus, markers: $markers, polylines: $polylines)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DriverEnRouteToPickupImpl &&
            (identical(other.tripData, tripData) ||
                other.tripData == tripData) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.driverLocation, driverLocation) ||
                other.driverLocation == driverLocation) &&
            (identical(other.lastUpdateTimestamp, lastUpdateTimestamp) ||
                other.lastUpdateTimestamp == lastUpdateTimestamp) &&
            (identical(other.onlineStatus, onlineStatus) ||
                other.onlineStatus == onlineStatus) &&
            const DeepCollectionEquality().equals(other._markers, _markers) &&
            const DeepCollectionEquality()
                .equals(other._polylines, _polylines));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      tripData,
      driverId,
      driverLocation,
      lastUpdateTimestamp,
      onlineStatus,
      const DeepCollectionEquality().hash(_markers),
      const DeepCollectionEquality().hash(_polylines));

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DriverEnRouteToPickupImplCopyWith<_$DriverEnRouteToPickupImpl>
      get copyWith => __$$DriverEnRouteToPickupImplCopyWithImpl<
          _$DriverEnRouteToPickupImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return driverEnRouteToPickup(tripData, driverId, driverLocation,
        lastUpdateTimestamp, onlineStatus, markers, polylines);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return driverEnRouteToPickup?.call(tripData, driverId, driverLocation,
        lastUpdateTimestamp, onlineStatus, markers, polylines);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (driverEnRouteToPickup != null) {
      return driverEnRouteToPickup(tripData, driverId, driverLocation,
          lastUpdateTimestamp, onlineStatus, markers, polylines);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return driverEnRouteToPickup(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return driverEnRouteToPickup?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (driverEnRouteToPickup != null) {
      return driverEnRouteToPickup(this);
    }
    return orElse();
  }
}

abstract class DriverEnRouteToPickup implements MapState {
  const factory DriverEnRouteToPickup(
      {required final TripData tripData,
      required final int driverId,
      final LatLng? driverLocation,
      final DateTime? lastUpdateTimestamp,
      final DriverOnlineStatus onlineStatus,
      final Set<Marker> markers,
      final Set<Polyline> polylines}) = _$DriverEnRouteToPickupImpl;

  TripData get tripData;
  int get driverId;
  LatLng? get driverLocation;
  DateTime? get lastUpdateTimestamp;
  DriverOnlineStatus get onlineStatus;
  Set<Marker> get markers; // Driver marker, pickup marker
  Set<Polyline> get polylines;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DriverEnRouteToPickupImplCopyWith<_$DriverEnRouteToPickupImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TripInProgressImplCopyWith<$Res> {
  factory _$$TripInProgressImplCopyWith(_$TripInProgressImpl value,
          $Res Function(_$TripInProgressImpl) then) =
      __$$TripInProgressImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {TripData tripData,
      int driverId,
      LatLng? driverLocation,
      DateTime? lastUpdateTimestamp,
      DriverOnlineStatus onlineStatus,
      Set<Marker> markers,
      Set<Polyline> polylines});
}

/// @nodoc
class __$$TripInProgressImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$TripInProgressImpl>
    implements _$$TripInProgressImplCopyWith<$Res> {
  __$$TripInProgressImplCopyWithImpl(
      _$TripInProgressImpl _value, $Res Function(_$TripInProgressImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tripData = null,
    Object? driverId = null,
    Object? driverLocation = freezed,
    Object? lastUpdateTimestamp = freezed,
    Object? onlineStatus = null,
    Object? markers = null,
    Object? polylines = null,
  }) {
    return _then(_$TripInProgressImpl(
      tripData: null == tripData
          ? _value.tripData
          : tripData // ignore: cast_nullable_to_non_nullable
              as TripData,
      driverId: null == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as int,
      driverLocation: freezed == driverLocation
          ? _value.driverLocation
          : driverLocation // ignore: cast_nullable_to_non_nullable
              as LatLng?,
      lastUpdateTimestamp: freezed == lastUpdateTimestamp
          ? _value.lastUpdateTimestamp
          : lastUpdateTimestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      onlineStatus: null == onlineStatus
          ? _value.onlineStatus
          : onlineStatus // ignore: cast_nullable_to_non_nullable
              as DriverOnlineStatus,
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      polylines: null == polylines
          ? _value._polylines
          : polylines // ignore: cast_nullable_to_non_nullable
              as Set<Polyline>,
    ));
  }
}

/// @nodoc

class _$TripInProgressImpl implements TripInProgress {
  const _$TripInProgressImpl(
      {required this.tripData,
      required this.driverId,
      this.driverLocation,
      this.lastUpdateTimestamp,
      this.onlineStatus = DriverOnlineStatus.unknown,
      final Set<Marker> markers = const {},
      final Set<Polyline> polylines = const {}})
      : _markers = markers,
        _polylines = polylines;

  @override
  final TripData tripData;
  @override
  final int driverId;
  @override
  final LatLng? driverLocation;
  @override
  final DateTime? lastUpdateTimestamp;
  @override
  @JsonKey()
  final DriverOnlineStatus onlineStatus;
  final Set<Marker> _markers;
  @override
  @JsonKey()
  Set<Marker> get markers {
    if (_markers is EqualUnmodifiableSetView) return _markers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_markers);
  }

// Driver marker, destination marker
  final Set<Polyline> _polylines;
// Driver marker, destination marker
  @override
  @JsonKey()
  Set<Polyline> get polylines {
    if (_polylines is EqualUnmodifiableSetView) return _polylines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_polylines);
  }

  @override
  String toString() {
    return 'MapState.tripInProgress(tripData: $tripData, driverId: $driverId, driverLocation: $driverLocation, lastUpdateTimestamp: $lastUpdateTimestamp, onlineStatus: $onlineStatus, markers: $markers, polylines: $polylines)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TripInProgressImpl &&
            (identical(other.tripData, tripData) ||
                other.tripData == tripData) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.driverLocation, driverLocation) ||
                other.driverLocation == driverLocation) &&
            (identical(other.lastUpdateTimestamp, lastUpdateTimestamp) ||
                other.lastUpdateTimestamp == lastUpdateTimestamp) &&
            (identical(other.onlineStatus, onlineStatus) ||
                other.onlineStatus == onlineStatus) &&
            const DeepCollectionEquality().equals(other._markers, _markers) &&
            const DeepCollectionEquality()
                .equals(other._polylines, _polylines));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      tripData,
      driverId,
      driverLocation,
      lastUpdateTimestamp,
      onlineStatus,
      const DeepCollectionEquality().hash(_markers),
      const DeepCollectionEquality().hash(_polylines));

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TripInProgressImplCopyWith<_$TripInProgressImpl> get copyWith =>
      __$$TripInProgressImplCopyWithImpl<_$TripInProgressImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return tripInProgress(tripData, driverId, driverLocation,
        lastUpdateTimestamp, onlineStatus, markers, polylines);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return tripInProgress?.call(tripData, driverId, driverLocation,
        lastUpdateTimestamp, onlineStatus, markers, polylines);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (tripInProgress != null) {
      return tripInProgress(tripData, driverId, driverLocation,
          lastUpdateTimestamp, onlineStatus, markers, polylines);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return tripInProgress(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return tripInProgress?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (tripInProgress != null) {
      return tripInProgress(this);
    }
    return orElse();
  }
}

abstract class TripInProgress implements MapState {
  const factory TripInProgress(
      {required final TripData tripData,
      required final int driverId,
      final LatLng? driverLocation,
      final DateTime? lastUpdateTimestamp,
      final DriverOnlineStatus onlineStatus,
      final Set<Marker> markers,
      final Set<Polyline> polylines}) = _$TripInProgressImpl;

  TripData get tripData;
  int get driverId;
  LatLng? get driverLocation;
  DateTime? get lastUpdateTimestamp;
  DriverOnlineStatus get onlineStatus;
  Set<Marker> get markers; // Driver marker, destination marker
  Set<Polyline> get polylines;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TripInProgressImplCopyWith<_$TripInProgressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TripLoadingImplCopyWith<$Res> {
  factory _$$TripLoadingImplCopyWith(
          _$TripLoadingImpl value, $Res Function(_$TripLoadingImpl) then) =
      __$$TripLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TripLoadingImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$TripLoadingImpl>
    implements _$$TripLoadingImplCopyWith<$Res> {
  __$$TripLoadingImplCopyWithImpl(
      _$TripLoadingImpl _value, $Res Function(_$TripLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TripLoadingImpl implements TripLoading {
  const _$TripLoadingImpl();

  @override
  String toString() {
    return 'MapState.tripLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TripLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return tripLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return tripLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (tripLoading != null) {
      return tripLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return tripLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return tripLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (tripLoading != null) {
      return tripLoading(this);
    }
    return orElse();
  }
}

abstract class TripLoading implements MapState {
  const factory TripLoading() = _$TripLoadingImpl;
}

/// @nodoc
abstract class _$$TripCancelledImplCopyWith<$Res> {
  factory _$$TripCancelledImplCopyWith(
          _$TripCancelledImpl value, $Res Function(_$TripCancelledImpl) then) =
      __$$TripCancelledImplCopyWithImpl<$Res>;
  @useResult
  $Res call({BaseResponse baseResponse});
}

/// @nodoc
class __$$TripCancelledImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$TripCancelledImpl>
    implements _$$TripCancelledImplCopyWith<$Res> {
  __$$TripCancelledImplCopyWithImpl(
      _$TripCancelledImpl _value, $Res Function(_$TripCancelledImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseResponse = null,
  }) {
    return _then(_$TripCancelledImpl(
      null == baseResponse
          ? _value.baseResponse
          : baseResponse // ignore: cast_nullable_to_non_nullable
              as BaseResponse,
    ));
  }
}

/// @nodoc

class _$TripCancelledImpl implements TripCancelled {
  const _$TripCancelledImpl(this.baseResponse);

  @override
  final BaseResponse baseResponse;

  @override
  String toString() {
    return 'MapState.tripCancelled(baseResponse: $baseResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TripCancelledImpl &&
            (identical(other.baseResponse, baseResponse) ||
                other.baseResponse == baseResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, baseResponse);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TripCancelledImplCopyWith<_$TripCancelledImpl> get copyWith =>
      __$$TripCancelledImplCopyWithImpl<_$TripCancelledImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return tripCancelled(baseResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return tripCancelled?.call(baseResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (tripCancelled != null) {
      return tripCancelled(baseResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return tripCancelled(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return tripCancelled?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (tripCancelled != null) {
      return tripCancelled(this);
    }
    return orElse();
  }
}

abstract class TripCancelled implements MapState {
  const factory TripCancelled(final BaseResponse baseResponse) =
      _$TripCancelledImpl;

  BaseResponse get baseResponse;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TripCancelledImplCopyWith<_$TripCancelledImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TripExpiredImplCopyWith<$Res> {
  factory _$$TripExpiredImplCopyWith(
          _$TripExpiredImpl value, $Res Function(_$TripExpiredImpl) then) =
      __$$TripExpiredImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TripData tripData});
}

/// @nodoc
class __$$TripExpiredImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$TripExpiredImpl>
    implements _$$TripExpiredImplCopyWith<$Res> {
  __$$TripExpiredImplCopyWithImpl(
      _$TripExpiredImpl _value, $Res Function(_$TripExpiredImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tripData = null,
  }) {
    return _then(_$TripExpiredImpl(
      tripData: null == tripData
          ? _value.tripData
          : tripData // ignore: cast_nullable_to_non_nullable
              as TripData,
    ));
  }
}

/// @nodoc

class _$TripExpiredImpl implements TripExpired {
  const _$TripExpiredImpl({required this.tripData});

  @override
  final TripData tripData;

  @override
  String toString() {
    return 'MapState.tripExpired(tripData: $tripData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TripExpiredImpl &&
            (identical(other.tripData, tripData) ||
                other.tripData == tripData));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tripData);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TripExpiredImplCopyWith<_$TripExpiredImpl> get copyWith =>
      __$$TripExpiredImplCopyWithImpl<_$TripExpiredImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return tripExpired(tripData);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return tripExpired?.call(tripData);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (tripExpired != null) {
      return tripExpired(tripData);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return tripExpired(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return tripExpired?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (tripExpired != null) {
      return tripExpired(this);
    }
    return orElse();
  }
}

abstract class TripExpired implements MapState {
  const factory TripExpired({required final TripData tripData}) =
      _$TripExpiredImpl;

  TripData get tripData;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TripExpiredImplCopyWith<_$TripExpiredImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RatingDriverImplCopyWith<$Res> {
  factory _$$RatingDriverImplCopyWith(
          _$RatingDriverImpl value, $Res Function(_$RatingDriverImpl) then) =
      __$$RatingDriverImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ReviewTrainerClientResponse reviewTrainerClientResponse});
}

/// @nodoc
class __$$RatingDriverImplCopyWithImpl<$Res>
    extends _$MapStateCopyWithImpl<$Res, _$RatingDriverImpl>
    implements _$$RatingDriverImplCopyWith<$Res> {
  __$$RatingDriverImplCopyWithImpl(
      _$RatingDriverImpl _value, $Res Function(_$RatingDriverImpl) _then)
      : super(_value, _then);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reviewTrainerClientResponse = null,
  }) {
    return _then(_$RatingDriverImpl(
      null == reviewTrainerClientResponse
          ? _value.reviewTrainerClientResponse
          : reviewTrainerClientResponse // ignore: cast_nullable_to_non_nullable
              as ReviewTrainerClientResponse,
    ));
  }
}

/// @nodoc

class _$RatingDriverImpl implements RatingDriver {
  const _$RatingDriverImpl(this.reviewTrainerClientResponse);

  @override
  final ReviewTrainerClientResponse reviewTrainerClientResponse;

  @override
  String toString() {
    return 'MapState.ratingDriverSuccess(reviewTrainerClientResponse: $reviewTrainerClientResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RatingDriverImpl &&
            (identical(other.reviewTrainerClientResponse,
                    reviewTrainerClientResponse) ||
                other.reviewTrainerClientResponse ==
                    reviewTrainerClientResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reviewTrainerClientResponse);

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RatingDriverImplCopyWith<_$RatingDriverImpl> get copyWith =>
      __$$RatingDriverImplCopyWithImpl<_$RatingDriverImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingTripStatus,
    required TResult Function(
            LocationModel? initialLocation, Set<Marker> markers)
        readyToBook,
    required TResult Function(String message) locationPermissionError,
    required TResult Function() loadingLocation,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)
        sourceSelected,
    required TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)
        selectingDestination,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)
        destinationSelected,
    required TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)
        routeCalculated,
    required TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)
        driverEnRoute,
    required TResult Function(String message) error,
    required TResult Function() requestDriverLoading,
    required TResult Function(NearestDriverResponse narestDriverResponse)
        requestDriverSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) requestDriverError,
    required TResult Function() sendRequestLoading,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        sendRequestSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) sendRequestError,
    required TResult Function(bool isEnabled) checkGpsStatus,
    required TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)
        waitingForDriverAcceptance,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        driverEnRouteToPickup,
    required TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)
        tripInProgress,
    required TResult Function() tripLoading,
    required TResult Function(BaseResponse baseResponse) tripCancelled,
    required TResult Function(TripData tripData) tripExpired,
    required TResult Function(
            ReviewTrainerClientResponse reviewTrainerClientResponse)
        ratingDriverSuccess,
  }) {
    return ratingDriverSuccess(reviewTrainerClientResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingTripStatus,
    TResult? Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult? Function(String message)? locationPermissionError,
    TResult? Function()? loadingLocation,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult? Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult? Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult? Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult? Function(String message)? error,
    TResult? Function()? requestDriverLoading,
    TResult? Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult? Function()? sendRequestLoading,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult? Function(bool isEnabled)? checkGpsStatus,
    TResult? Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult? Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult? Function()? tripLoading,
    TResult? Function(BaseResponse baseResponse)? tripCancelled,
    TResult? Function(TripData tripData)? tripExpired,
    TResult? Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
  }) {
    return ratingDriverSuccess?.call(reviewTrainerClientResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingTripStatus,
    TResult Function(LocationModel? initialLocation, Set<Marker> markers)?
        readyToBook,
    TResult Function(String message)? locationPermissionError,
    TResult Function()? loadingLocation,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching)?
        sourceSelected,
    TResult Function(
            LocationModel sourceLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            String searchQuery,
            List<PlacePrediction> searchResults,
            bool showSuggestions,
            bool isSearching,
            bool isLoading)?
        selectingDestination,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            SearchContext searchContext,
            bool isCalculatingRoute)?
        destinationSelected,
    TResult Function(
            LocationModel sourceLocation,
            LocationModel destinationLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            SearchContext searchContext)?
        routeCalculated,
    TResult Function(
            LocationModel sourceLocation,
            DriverModel driver,
            LocationModel driverLocation,
            Set<Marker> markers,
            Set<Polyline> polylines,
            String? eta)?
        driverEnRoute,
    TResult Function(String message)? error,
    TResult Function()? requestDriverLoading,
    TResult Function(NearestDriverResponse narestDriverResponse)?
        requestDriverSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? requestDriverError,
    TResult Function()? sendRequestLoading,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        sendRequestSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? sendRequestError,
    TResult Function(bool isEnabled)? checkGpsStatus,
    TResult Function(
            TripData tripData, Set<Marker> markers, Set<Polyline> polylines)?
        waitingForDriverAcceptance,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        driverEnRouteToPickup,
    TResult Function(
            TripData tripData,
            int driverId,
            LatLng? driverLocation,
            DateTime? lastUpdateTimestamp,
            DriverOnlineStatus onlineStatus,
            Set<Marker> markers,
            Set<Polyline> polylines)?
        tripInProgress,
    TResult Function()? tripLoading,
    TResult Function(BaseResponse baseResponse)? tripCancelled,
    TResult Function(TripData tripData)? tripExpired,
    TResult Function(ReviewTrainerClientResponse reviewTrainerClientResponse)?
        ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (ratingDriverSuccess != null) {
      return ratingDriverSuccess(reviewTrainerClientResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(CheckingTripStatus value) checkingTripStatus,
    required TResult Function(ReadyToBook value) readyToBook,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
    required TResult Function(LoadingLocation value) loadingLocation,
    required TResult Function(SourceSelected value) sourceSelected,
    required TResult Function(SelectingDestination value) selectingDestination,
    required TResult Function(DestinationSelected value) destinationSelected,
    required TResult Function(RouteCalculated value) routeCalculated,
    required TResult Function(DriverEnRoute value) driverEnRoute,
    required TResult Function(Error value) error,
    required TResult Function(RequestDriverLoading value) requestDriverLoading,
    required TResult Function(RequestDriverSuccess value) requestDriverSuccess,
    required TResult Function(RequestDriverError value) requestDriverError,
    required TResult Function(SendRequestLoading value) sendRequestLoading,
    required TResult Function(SendRequestSuccess value) sendRequestSuccess,
    required TResult Function(SendRequestError value) sendRequestError,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
    required TResult Function(WaitingForDriverAcceptance value)
        waitingForDriverAcceptance,
    required TResult Function(DriverEnRouteToPickup value)
        driverEnRouteToPickup,
    required TResult Function(TripInProgress value) tripInProgress,
    required TResult Function(TripLoading value) tripLoading,
    required TResult Function(TripCancelled value) tripCancelled,
    required TResult Function(TripExpired value) tripExpired,
    required TResult Function(RatingDriver value) ratingDriverSuccess,
  }) {
    return ratingDriverSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(CheckingTripStatus value)? checkingTripStatus,
    TResult? Function(ReadyToBook value)? readyToBook,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
    TResult? Function(LoadingLocation value)? loadingLocation,
    TResult? Function(SourceSelected value)? sourceSelected,
    TResult? Function(SelectingDestination value)? selectingDestination,
    TResult? Function(DestinationSelected value)? destinationSelected,
    TResult? Function(RouteCalculated value)? routeCalculated,
    TResult? Function(DriverEnRoute value)? driverEnRoute,
    TResult? Function(Error value)? error,
    TResult? Function(RequestDriverLoading value)? requestDriverLoading,
    TResult? Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult? Function(RequestDriverError value)? requestDriverError,
    TResult? Function(SendRequestLoading value)? sendRequestLoading,
    TResult? Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult? Function(SendRequestError value)? sendRequestError,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
    TResult? Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult? Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult? Function(TripInProgress value)? tripInProgress,
    TResult? Function(TripLoading value)? tripLoading,
    TResult? Function(TripCancelled value)? tripCancelled,
    TResult? Function(TripExpired value)? tripExpired,
    TResult? Function(RatingDriver value)? ratingDriverSuccess,
  }) {
    return ratingDriverSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(CheckingTripStatus value)? checkingTripStatus,
    TResult Function(ReadyToBook value)? readyToBook,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    TResult Function(LoadingLocation value)? loadingLocation,
    TResult Function(SourceSelected value)? sourceSelected,
    TResult Function(SelectingDestination value)? selectingDestination,
    TResult Function(DestinationSelected value)? destinationSelected,
    TResult Function(RouteCalculated value)? routeCalculated,
    TResult Function(DriverEnRoute value)? driverEnRoute,
    TResult Function(Error value)? error,
    TResult Function(RequestDriverLoading value)? requestDriverLoading,
    TResult Function(RequestDriverSuccess value)? requestDriverSuccess,
    TResult Function(RequestDriverError value)? requestDriverError,
    TResult Function(SendRequestLoading value)? sendRequestLoading,
    TResult Function(SendRequestSuccess value)? sendRequestSuccess,
    TResult Function(SendRequestError value)? sendRequestError,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    TResult Function(WaitingForDriverAcceptance value)?
        waitingForDriverAcceptance,
    TResult Function(DriverEnRouteToPickup value)? driverEnRouteToPickup,
    TResult Function(TripInProgress value)? tripInProgress,
    TResult Function(TripLoading value)? tripLoading,
    TResult Function(TripCancelled value)? tripCancelled,
    TResult Function(TripExpired value)? tripExpired,
    TResult Function(RatingDriver value)? ratingDriverSuccess,
    required TResult orElse(),
  }) {
    if (ratingDriverSuccess != null) {
      return ratingDriverSuccess(this);
    }
    return orElse();
  }
}

abstract class RatingDriver implements MapState {
  const factory RatingDriver(
          final ReviewTrainerClientResponse reviewTrainerClientResponse) =
      _$RatingDriverImpl;

  ReviewTrainerClientResponse get reviewTrainerClientResponse;

  /// Create a copy of MapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RatingDriverImplCopyWith<_$RatingDriverImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
