// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TripState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TripStateCopyWith<$Res> {
  factory $TripStateCopyWith(TripState value, $Res Function(TripState) then) =
      _$TripStateCopyWithImpl<$Res, TripState>;
}

/// @nodoc
class _$TripStateCopyWithImpl<$Res, $Val extends TripState>
    implements $TripStateCopyWith<$Res> {
  _$TripStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TripState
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
    extends _$TripStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'TripState.initial()';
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
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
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
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class Initial implements TripState {
  const factory Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'TripState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class Loading implements TripState {
  const factory Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ApiErrorModel apiErrorModel});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiErrorModel = null,
  }) {
    return _then(_$ErrorImpl(
      null == apiErrorModel
          ? _value.apiErrorModel
          : apiErrorModel // ignore: cast_nullable_to_non_nullable
              as ApiErrorModel,
    ));
  }
}

/// @nodoc

class _$ErrorImpl implements Error {
  const _$ErrorImpl(this.apiErrorModel);

  @override
  final ApiErrorModel apiErrorModel;

  @override
  String toString() {
    return 'TripState.error(apiErrorModel: $apiErrorModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.apiErrorModel, apiErrorModel) ||
                other.apiErrorModel == apiErrorModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, apiErrorModel);

  /// Create a copy of TripState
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
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return error(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return error?.call(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(apiErrorModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class Error implements TripState {
  const factory Error(final ApiErrorModel apiErrorModel) = _$ErrorImpl;

  ApiErrorModel get apiErrorModel;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadedImplCopyWith<$Res> {
  factory _$$LoadedImplCopyWith(
          _$LoadedImpl value, $Res Function(_$LoadedImpl) then) =
      __$$LoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {TripStatusResponse? tripStatusResponse,
      LocationModel? currentDriverLocation,
      LatLng? currentLocationLatLng});

  $LocationModelCopyWith<$Res>? get currentDriverLocation;
}

/// @nodoc
class __$$LoadedImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$LoadedImpl>
    implements _$$LoadedImplCopyWith<$Res> {
  __$$LoadedImplCopyWithImpl(
      _$LoadedImpl _value, $Res Function(_$LoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tripStatusResponse = freezed,
    Object? currentDriverLocation = freezed,
    Object? currentLocationLatLng = freezed,
  }) {
    return _then(_$LoadedImpl(
      tripStatusResponse: freezed == tripStatusResponse
          ? _value.tripStatusResponse
          : tripStatusResponse // ignore: cast_nullable_to_non_nullable
              as TripStatusResponse?,
      currentDriverLocation: freezed == currentDriverLocation
          ? _value.currentDriverLocation
          : currentDriverLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel?,
      currentLocationLatLng: freezed == currentLocationLatLng
          ? _value.currentLocationLatLng
          : currentLocationLatLng // ignore: cast_nullable_to_non_nullable
              as LatLng?,
    ));
  }

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res>? get currentDriverLocation {
    if (_value.currentDriverLocation == null) {
      return null;
    }

    return $LocationModelCopyWith<$Res>(_value.currentDriverLocation!, (value) {
      return _then(_value.copyWith(currentDriverLocation: value));
    });
  }
}

/// @nodoc

class _$LoadedImpl implements Loaded {
  const _$LoadedImpl(
      {this.tripStatusResponse,
      this.currentDriverLocation,
      this.currentLocationLatLng});

  @override
  final TripStatusResponse? tripStatusResponse;
  @override
  final LocationModel? currentDriverLocation;
  @override
  final LatLng? currentLocationLatLng;

  @override
  String toString() {
    return 'TripState.loaded(tripStatusResponse: $tripStatusResponse, currentDriverLocation: $currentDriverLocation, currentLocationLatLng: $currentLocationLatLng)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadedImpl &&
            (identical(other.tripStatusResponse, tripStatusResponse) ||
                other.tripStatusResponse == tripStatusResponse) &&
            (identical(other.currentDriverLocation, currentDriverLocation) ||
                other.currentDriverLocation == currentDriverLocation) &&
            (identical(other.currentLocationLatLng, currentLocationLatLng) ||
                other.currentLocationLatLng == currentLocationLatLng));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tripStatusResponse,
      currentDriverLocation, currentLocationLatLng);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      __$$LoadedImplCopyWithImpl<_$LoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return loaded(
        tripStatusResponse, currentDriverLocation, currentLocationLatLng);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return loaded?.call(
        tripStatusResponse, currentDriverLocation, currentLocationLatLng);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(
          tripStatusResponse, currentDriverLocation, currentLocationLatLng);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class Loaded implements TripState {
  const factory Loaded(
      {final TripStatusResponse? tripStatusResponse,
      final LocationModel? currentDriverLocation,
      final LatLng? currentLocationLatLng}) = _$LoadedImpl;

  TripStatusResponse? get tripStatusResponse;
  LocationModel? get currentDriverLocation;
  LatLng? get currentLocationLatLng;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdatePolylinesOnLocationUpdateImplCopyWith<$Res> {
  factory _$$UpdatePolylinesOnLocationUpdateImplCopyWith(
          _$UpdatePolylinesOnLocationUpdateImpl value,
          $Res Function(_$UpdatePolylinesOnLocationUpdateImpl) then) =
      __$$UpdatePolylinesOnLocationUpdateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TripStatusResponse? tripStatusResponse});
}

/// @nodoc
class __$$UpdatePolylinesOnLocationUpdateImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$UpdatePolylinesOnLocationUpdateImpl>
    implements _$$UpdatePolylinesOnLocationUpdateImplCopyWith<$Res> {
  __$$UpdatePolylinesOnLocationUpdateImplCopyWithImpl(
      _$UpdatePolylinesOnLocationUpdateImpl _value,
      $Res Function(_$UpdatePolylinesOnLocationUpdateImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tripStatusResponse = freezed,
  }) {
    return _then(_$UpdatePolylinesOnLocationUpdateImpl(
      tripStatusResponse: freezed == tripStatusResponse
          ? _value.tripStatusResponse
          : tripStatusResponse // ignore: cast_nullable_to_non_nullable
              as TripStatusResponse?,
    ));
  }
}

/// @nodoc

class _$UpdatePolylinesOnLocationUpdateImpl
    implements UpdatePolylinesOnLocationUpdate {
  const _$UpdatePolylinesOnLocationUpdateImpl({this.tripStatusResponse});

  @override
  final TripStatusResponse? tripStatusResponse;

  @override
  String toString() {
    return 'TripState.updatePolylinesOnLocationUpdate(tripStatusResponse: $tripStatusResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdatePolylinesOnLocationUpdateImpl &&
            (identical(other.tripStatusResponse, tripStatusResponse) ||
                other.tripStatusResponse == tripStatusResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tripStatusResponse);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdatePolylinesOnLocationUpdateImplCopyWith<
          _$UpdatePolylinesOnLocationUpdateImpl>
      get copyWith => __$$UpdatePolylinesOnLocationUpdateImplCopyWithImpl<
          _$UpdatePolylinesOnLocationUpdateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return updatePolylinesOnLocationUpdate(tripStatusResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return updatePolylinesOnLocationUpdate?.call(tripStatusResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (updatePolylinesOnLocationUpdate != null) {
      return updatePolylinesOnLocationUpdate(tripStatusResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return updatePolylinesOnLocationUpdate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return updatePolylinesOnLocationUpdate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (updatePolylinesOnLocationUpdate != null) {
      return updatePolylinesOnLocationUpdate(this);
    }
    return orElse();
  }
}

abstract class UpdatePolylinesOnLocationUpdate implements TripState {
  const factory UpdatePolylinesOnLocationUpdate(
          {final TripStatusResponse? tripStatusResponse}) =
      _$UpdatePolylinesOnLocationUpdateImpl;

  TripStatusResponse? get tripStatusResponse;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdatePolylinesOnLocationUpdateImplCopyWith<
          _$UpdatePolylinesOnLocationUpdateImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AcceptedTripImplCopyWith<$Res> {
  factory _$$AcceptedTripImplCopyWith(
          _$AcceptedTripImpl value, $Res Function(_$AcceptedTripImpl) then) =
      __$$AcceptedTripImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ClientRequestOrderResponse clientRequestOrderResponse});
}

/// @nodoc
class __$$AcceptedTripImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$AcceptedTripImpl>
    implements _$$AcceptedTripImplCopyWith<$Res> {
  __$$AcceptedTripImplCopyWithImpl(
      _$AcceptedTripImpl _value, $Res Function(_$AcceptedTripImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? clientRequestOrderResponse = null,
  }) {
    return _then(_$AcceptedTripImpl(
      null == clientRequestOrderResponse
          ? _value.clientRequestOrderResponse
          : clientRequestOrderResponse // ignore: cast_nullable_to_non_nullable
              as ClientRequestOrderResponse,
    ));
  }
}

/// @nodoc

class _$AcceptedTripImpl implements AcceptedTrip {
  const _$AcceptedTripImpl(this.clientRequestOrderResponse);

  @override
  final ClientRequestOrderResponse clientRequestOrderResponse;

  @override
  String toString() {
    return 'TripState.acceptedTrip(clientRequestOrderResponse: $clientRequestOrderResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AcceptedTripImpl &&
            (identical(other.clientRequestOrderResponse,
                    clientRequestOrderResponse) ||
                other.clientRequestOrderResponse ==
                    clientRequestOrderResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, clientRequestOrderResponse);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AcceptedTripImplCopyWith<_$AcceptedTripImpl> get copyWith =>
      __$$AcceptedTripImplCopyWithImpl<_$AcceptedTripImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return acceptedTrip(clientRequestOrderResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return acceptedTrip?.call(clientRequestOrderResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (acceptedTrip != null) {
      return acceptedTrip(clientRequestOrderResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return acceptedTrip(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return acceptedTrip?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (acceptedTrip != null) {
      return acceptedTrip(this);
    }
    return orElse();
  }
}

abstract class AcceptedTrip implements TripState {
  const factory AcceptedTrip(
          final ClientRequestOrderResponse clientRequestOrderResponse) =
      _$AcceptedTripImpl;

  ClientRequestOrderResponse get clientRequestOrderResponse;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AcceptedTripImplCopyWith<_$AcceptedTripImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnacceptedTripImplCopyWith<$Res> {
  factory _$$UnacceptedTripImplCopyWith(_$UnacceptedTripImpl value,
          $Res Function(_$UnacceptedTripImpl) then) =
      __$$UnacceptedTripImplCopyWithImpl<$Res>;
  @useResult
  $Res call({BaseResponse baseResponse});
}

/// @nodoc
class __$$UnacceptedTripImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$UnacceptedTripImpl>
    implements _$$UnacceptedTripImplCopyWith<$Res> {
  __$$UnacceptedTripImplCopyWithImpl(
      _$UnacceptedTripImpl _value, $Res Function(_$UnacceptedTripImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseResponse = null,
  }) {
    return _then(_$UnacceptedTripImpl(
      null == baseResponse
          ? _value.baseResponse
          : baseResponse // ignore: cast_nullable_to_non_nullable
              as BaseResponse,
    ));
  }
}

/// @nodoc

class _$UnacceptedTripImpl implements UnacceptedTrip {
  const _$UnacceptedTripImpl(this.baseResponse);

  @override
  final BaseResponse baseResponse;

  @override
  String toString() {
    return 'TripState.unacceptedTrip(baseResponse: $baseResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnacceptedTripImpl &&
            (identical(other.baseResponse, baseResponse) ||
                other.baseResponse == baseResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, baseResponse);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnacceptedTripImplCopyWith<_$UnacceptedTripImpl> get copyWith =>
      __$$UnacceptedTripImplCopyWithImpl<_$UnacceptedTripImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return unacceptedTrip(baseResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return unacceptedTrip?.call(baseResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (unacceptedTrip != null) {
      return unacceptedTrip(baseResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return unacceptedTrip(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return unacceptedTrip?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (unacceptedTrip != null) {
      return unacceptedTrip(this);
    }
    return orElse();
  }
}

abstract class UnacceptedTrip implements TripState {
  const factory UnacceptedTrip(final BaseResponse baseResponse) =
      _$UnacceptedTripImpl;

  BaseResponse get baseResponse;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnacceptedTripImplCopyWith<_$UnacceptedTripImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SaveLocationImplCopyWith<$Res> {
  factory _$$SaveLocationImplCopyWith(
          _$SaveLocationImpl value, $Res Function(_$SaveLocationImpl) then) =
      __$$SaveLocationImplCopyWithImpl<$Res>;
  @useResult
  $Res call({NearestTrainersResponse nearestTrainersResponse});
}

/// @nodoc
class __$$SaveLocationImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$SaveLocationImpl>
    implements _$$SaveLocationImplCopyWith<$Res> {
  __$$SaveLocationImplCopyWithImpl(
      _$SaveLocationImpl _value, $Res Function(_$SaveLocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nearestTrainersResponse = null,
  }) {
    return _then(_$SaveLocationImpl(
      null == nearestTrainersResponse
          ? _value.nearestTrainersResponse
          : nearestTrainersResponse // ignore: cast_nullable_to_non_nullable
              as NearestTrainersResponse,
    ));
  }
}

/// @nodoc

class _$SaveLocationImpl implements SaveLocation {
  const _$SaveLocationImpl(this.nearestTrainersResponse);

  @override
  final NearestTrainersResponse nearestTrainersResponse;

  @override
  String toString() {
    return 'TripState.saveLocation(nearestTrainersResponse: $nearestTrainersResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaveLocationImpl &&
            (identical(
                    other.nearestTrainersResponse, nearestTrainersResponse) ||
                other.nearestTrainersResponse == nearestTrainersResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, nearestTrainersResponse);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SaveLocationImplCopyWith<_$SaveLocationImpl> get copyWith =>
      __$$SaveLocationImplCopyWithImpl<_$SaveLocationImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return saveLocation(nearestTrainersResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return saveLocation?.call(nearestTrainersResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (saveLocation != null) {
      return saveLocation(nearestTrainersResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return saveLocation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return saveLocation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (saveLocation != null) {
      return saveLocation(this);
    }
    return orElse();
  }
}

abstract class SaveLocation implements TripState {
  const factory SaveLocation(
          final NearestTrainersResponse nearestTrainersResponse) =
      _$SaveLocationImpl;

  NearestTrainersResponse get nearestTrainersResponse;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SaveLocationImplCopyWith<_$SaveLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StartTripImplCopyWith<$Res> {
  factory _$$StartTripImplCopyWith(
          _$StartTripImpl value, $Res Function(_$StartTripImpl) then) =
      __$$StartTripImplCopyWithImpl<$Res>;
  @useResult
  $Res call({BaseResponse baseResponse});
}

/// @nodoc
class __$$StartTripImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$StartTripImpl>
    implements _$$StartTripImplCopyWith<$Res> {
  __$$StartTripImplCopyWithImpl(
      _$StartTripImpl _value, $Res Function(_$StartTripImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseResponse = null,
  }) {
    return _then(_$StartTripImpl(
      null == baseResponse
          ? _value.baseResponse
          : baseResponse // ignore: cast_nullable_to_non_nullable
              as BaseResponse,
    ));
  }
}

/// @nodoc

class _$StartTripImpl implements StartTrip {
  const _$StartTripImpl(this.baseResponse);

  @override
  final BaseResponse baseResponse;

  @override
  String toString() {
    return 'TripState.startTrip(baseResponse: $baseResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StartTripImpl &&
            (identical(other.baseResponse, baseResponse) ||
                other.baseResponse == baseResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, baseResponse);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StartTripImplCopyWith<_$StartTripImpl> get copyWith =>
      __$$StartTripImplCopyWithImpl<_$StartTripImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return startTrip(baseResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return startTrip?.call(baseResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (startTrip != null) {
      return startTrip(baseResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return startTrip(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return startTrip?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (startTrip != null) {
      return startTrip(this);
    }
    return orElse();
  }
}

abstract class StartTrip implements TripState {
  const factory StartTrip(final BaseResponse baseResponse) = _$StartTripImpl;

  BaseResponse get baseResponse;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartTripImplCopyWith<_$StartTripImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CancelledTripImplCopyWith<$Res> {
  factory _$$CancelledTripImplCopyWith(
          _$CancelledTripImpl value, $Res Function(_$CancelledTripImpl) then) =
      __$$CancelledTripImplCopyWithImpl<$Res>;
  @useResult
  $Res call({BaseResponse baseResponse});
}

/// @nodoc
class __$$CancelledTripImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$CancelledTripImpl>
    implements _$$CancelledTripImplCopyWith<$Res> {
  __$$CancelledTripImplCopyWithImpl(
      _$CancelledTripImpl _value, $Res Function(_$CancelledTripImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseResponse = null,
  }) {
    return _then(_$CancelledTripImpl(
      null == baseResponse
          ? _value.baseResponse
          : baseResponse // ignore: cast_nullable_to_non_nullable
              as BaseResponse,
    ));
  }
}

/// @nodoc

class _$CancelledTripImpl implements CancelledTrip {
  const _$CancelledTripImpl(this.baseResponse);

  @override
  final BaseResponse baseResponse;

  @override
  String toString() {
    return 'TripState.cancelledTrip(baseResponse: $baseResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CancelledTripImpl &&
            (identical(other.baseResponse, baseResponse) ||
                other.baseResponse == baseResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, baseResponse);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CancelledTripImplCopyWith<_$CancelledTripImpl> get copyWith =>
      __$$CancelledTripImplCopyWithImpl<_$CancelledTripImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return cancelledTrip(baseResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return cancelledTrip?.call(baseResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (cancelledTrip != null) {
      return cancelledTrip(baseResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return cancelledTrip(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return cancelledTrip?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (cancelledTrip != null) {
      return cancelledTrip(this);
    }
    return orElse();
  }
}

abstract class CancelledTrip implements TripState {
  const factory CancelledTrip(final BaseResponse baseResponse) =
      _$CancelledTripImpl;

  BaseResponse get baseResponse;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CancelledTripImplCopyWith<_$CancelledTripImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$EndTripImplCopyWith<$Res> {
  factory _$$EndTripImplCopyWith(
          _$EndTripImpl value, $Res Function(_$EndTripImpl) then) =
      __$$EndTripImplCopyWithImpl<$Res>;
  @useResult
  $Res call({BaseResponse baseResponse});
}

/// @nodoc
class __$$EndTripImplCopyWithImpl<$Res>
    extends _$TripStateCopyWithImpl<$Res, _$EndTripImpl>
    implements _$$EndTripImplCopyWith<$Res> {
  __$$EndTripImplCopyWithImpl(
      _$EndTripImpl _value, $Res Function(_$EndTripImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseResponse = null,
  }) {
    return _then(_$EndTripImpl(
      null == baseResponse
          ? _value.baseResponse
          : baseResponse // ignore: cast_nullable_to_non_nullable
              as BaseResponse,
    ));
  }
}

/// @nodoc

class _$EndTripImpl implements EndTrip {
  const _$EndTripImpl(this.baseResponse);

  @override
  final BaseResponse baseResponse;

  @override
  String toString() {
    return 'TripState.endTrip(baseResponse: $baseResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EndTripImpl &&
            (identical(other.baseResponse, baseResponse) ||
                other.baseResponse == baseResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, baseResponse);

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EndTripImplCopyWith<_$EndTripImpl> get copyWith =>
      __$$EndTripImplCopyWithImpl<_$EndTripImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return endTrip(baseResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return endTrip?.call(baseResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (endTrip != null) {
      return endTrip(baseResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return endTrip(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return endTrip?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (endTrip != null) {
      return endTrip(this);
    }
    return orElse();
  }
}

abstract class EndTrip implements TripState {
  const factory EndTrip(final BaseResponse baseResponse) = _$EndTripImpl;

  BaseResponse get baseResponse;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EndTripImplCopyWith<_$EndTripImpl> get copyWith =>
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
    extends _$TripStateCopyWithImpl<$Res, _$CheckGpsStatusImpl>
    implements _$$CheckGpsStatusImplCopyWith<$Res> {
  __$$CheckGpsStatusImplCopyWithImpl(
      _$CheckGpsStatusImpl _value, $Res Function(_$CheckGpsStatusImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripState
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
    return 'TripState.checkGpsStatus(isEnabled: $isEnabled)';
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

  /// Create a copy of TripState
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
    required TResult Function() loading,
    required TResult Function(ApiErrorModel apiErrorModel) error,
    required TResult Function(TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation, LatLng? currentLocationLatLng)
        loaded,
    required TResult Function(TripStatusResponse? tripStatusResponse)
        updatePolylinesOnLocationUpdate,
    required TResult Function(
            ClientRequestOrderResponse clientRequestOrderResponse)
        acceptedTrip,
    required TResult Function(BaseResponse baseResponse) unacceptedTrip,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveLocation,
    required TResult Function(BaseResponse baseResponse) startTrip,
    required TResult Function(BaseResponse baseResponse) cancelledTrip,
    required TResult Function(BaseResponse baseResponse) endTrip,
    required TResult Function(bool isEnabled) checkGpsStatus,
  }) {
    return checkGpsStatus(isEnabled);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ApiErrorModel apiErrorModel)? error,
    TResult? Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult? Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult? Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult? Function(BaseResponse baseResponse)? startTrip,
    TResult? Function(BaseResponse baseResponse)? cancelledTrip,
    TResult? Function(BaseResponse baseResponse)? endTrip,
    TResult? Function(bool isEnabled)? checkGpsStatus,
  }) {
    return checkGpsStatus?.call(isEnabled);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ApiErrorModel apiErrorModel)? error,
    TResult Function(
            TripStatusResponse? tripStatusResponse,
            LocationModel? currentDriverLocation,
            LatLng? currentLocationLatLng)?
        loaded,
    TResult Function(TripStatusResponse? tripStatusResponse)?
        updatePolylinesOnLocationUpdate,
    TResult Function(ClientRequestOrderResponse clientRequestOrderResponse)?
        acceptedTrip,
    TResult Function(BaseResponse baseResponse)? unacceptedTrip,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveLocation,
    TResult Function(BaseResponse baseResponse)? startTrip,
    TResult Function(BaseResponse baseResponse)? cancelledTrip,
    TResult Function(BaseResponse baseResponse)? endTrip,
    TResult Function(bool isEnabled)? checkGpsStatus,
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
    required TResult Function(Loading value) loading,
    required TResult Function(Error value) error,
    required TResult Function(Loaded value) loaded,
    required TResult Function(UpdatePolylinesOnLocationUpdate value)
        updatePolylinesOnLocationUpdate,
    required TResult Function(AcceptedTrip value) acceptedTrip,
    required TResult Function(UnacceptedTrip value) unacceptedTrip,
    required TResult Function(SaveLocation value) saveLocation,
    required TResult Function(StartTrip value) startTrip,
    required TResult Function(CancelledTrip value) cancelledTrip,
    required TResult Function(EndTrip value) endTrip,
    required TResult Function(CheckGpsStatus value) checkGpsStatus,
  }) {
    return checkGpsStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Error value)? error,
    TResult? Function(Loaded value)? loaded,
    TResult? Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult? Function(AcceptedTrip value)? acceptedTrip,
    TResult? Function(UnacceptedTrip value)? unacceptedTrip,
    TResult? Function(SaveLocation value)? saveLocation,
    TResult? Function(StartTrip value)? startTrip,
    TResult? Function(CancelledTrip value)? cancelledTrip,
    TResult? Function(EndTrip value)? endTrip,
    TResult? Function(CheckGpsStatus value)? checkGpsStatus,
  }) {
    return checkGpsStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Error value)? error,
    TResult Function(Loaded value)? loaded,
    TResult Function(UpdatePolylinesOnLocationUpdate value)?
        updatePolylinesOnLocationUpdate,
    TResult Function(AcceptedTrip value)? acceptedTrip,
    TResult Function(UnacceptedTrip value)? unacceptedTrip,
    TResult Function(SaveLocation value)? saveLocation,
    TResult Function(StartTrip value)? startTrip,
    TResult Function(CancelledTrip value)? cancelledTrip,
    TResult Function(EndTrip value)? endTrip,
    TResult Function(CheckGpsStatus value)? checkGpsStatus,
    required TResult orElse(),
  }) {
    if (checkGpsStatus != null) {
      return checkGpsStatus(this);
    }
    return orElse();
  }
}

abstract class CheckGpsStatus implements TripState {
  const factory CheckGpsStatus(final bool isEnabled) = _$CheckGpsStatusImpl;

  bool get isEnabled;

  /// Create a copy of TripState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckGpsStatusImplCopyWith<_$CheckGpsStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
