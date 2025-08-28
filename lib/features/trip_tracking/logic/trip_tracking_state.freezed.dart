// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_tracking_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TripTrackingState<T> {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() locationPermissionDenied,
    required TResult Function() locationServiceDisabled,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        trackingStarted,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        tripStarted,
    required TResult Function() tripEnded,
    required TResult Function(String message) trackingError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? locationPermissionDenied,
    TResult? Function()? locationServiceDisabled,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult? Function()? tripEnded,
    TResult? Function(String message)? trackingError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? locationPermissionDenied,
    TResult Function()? locationServiceDisabled,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult Function()? tripEnded,
    TResult Function(String message)? trackingError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(Loading<T> value) loading,
    required TResult Function(LocationPermissionDenied<T> value)
        locationPermissionDenied,
    required TResult Function(LocationServiceDisabled<T> value)
        locationServiceDisabled,
    required TResult Function(TrackingStarted<T> value) trackingStarted,
    required TResult Function(TripStarted<T> value) tripStarted,
    required TResult Function(TripEnded<T> value) tripEnded,
    required TResult Function(TrackingError<T> value) trackingError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(Loading<T> value)? loading,
    TResult? Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult? Function(LocationServiceDisabled<T> value)?
        locationServiceDisabled,
    TResult? Function(TrackingStarted<T> value)? trackingStarted,
    TResult? Function(TripStarted<T> value)? tripStarted,
    TResult? Function(TripEnded<T> value)? tripEnded,
    TResult? Function(TrackingError<T> value)? trackingError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(Loading<T> value)? loading,
    TResult Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult Function(LocationServiceDisabled<T> value)? locationServiceDisabled,
    TResult Function(TrackingStarted<T> value)? trackingStarted,
    TResult Function(TripStarted<T> value)? tripStarted,
    TResult Function(TripEnded<T> value)? tripEnded,
    TResult Function(TrackingError<T> value)? trackingError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TripTrackingStateCopyWith<T, $Res> {
  factory $TripTrackingStateCopyWith(TripTrackingState<T> value,
          $Res Function(TripTrackingState<T>) then) =
      _$TripTrackingStateCopyWithImpl<T, $Res, TripTrackingState<T>>;
}

/// @nodoc
class _$TripTrackingStateCopyWithImpl<T, $Res,
        $Val extends TripTrackingState<T>>
    implements $TripTrackingStateCopyWith<T, $Res> {
  _$TripTrackingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<T, $Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl<T> value, $Res Function(_$InitialImpl<T>) then) =
      __$$InitialImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<T, $Res>
    extends _$TripTrackingStateCopyWithImpl<T, $Res, _$InitialImpl<T>>
    implements _$$InitialImplCopyWith<T, $Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl<T> _value, $Res Function(_$InitialImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl<T> implements Initial<T> {
  const _$InitialImpl();

  @override
  String toString() {
    return 'TripTrackingState<$T>.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() locationPermissionDenied,
    required TResult Function() locationServiceDisabled,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        trackingStarted,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        tripStarted,
    required TResult Function() tripEnded,
    required TResult Function(String message) trackingError,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? locationPermissionDenied,
    TResult? Function()? locationServiceDisabled,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult? Function()? tripEnded,
    TResult? Function(String message)? trackingError,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? locationPermissionDenied,
    TResult Function()? locationServiceDisabled,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult Function()? tripEnded,
    TResult Function(String message)? trackingError,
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
    required TResult Function(Initial<T> value) initial,
    required TResult Function(Loading<T> value) loading,
    required TResult Function(LocationPermissionDenied<T> value)
        locationPermissionDenied,
    required TResult Function(LocationServiceDisabled<T> value)
        locationServiceDisabled,
    required TResult Function(TrackingStarted<T> value) trackingStarted,
    required TResult Function(TripStarted<T> value) tripStarted,
    required TResult Function(TripEnded<T> value) tripEnded,
    required TResult Function(TrackingError<T> value) trackingError,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(Loading<T> value)? loading,
    TResult? Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult? Function(LocationServiceDisabled<T> value)?
        locationServiceDisabled,
    TResult? Function(TrackingStarted<T> value)? trackingStarted,
    TResult? Function(TripStarted<T> value)? tripStarted,
    TResult? Function(TripEnded<T> value)? tripEnded,
    TResult? Function(TrackingError<T> value)? trackingError,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(Loading<T> value)? loading,
    TResult Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult Function(LocationServiceDisabled<T> value)? locationServiceDisabled,
    TResult Function(TrackingStarted<T> value)? trackingStarted,
    TResult Function(TripStarted<T> value)? tripStarted,
    TResult Function(TripEnded<T> value)? tripEnded,
    TResult Function(TrackingError<T> value)? trackingError,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class Initial<T> implements TripTrackingState<T> {
  const factory Initial() = _$InitialImpl<T>;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<T, $Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl<T> value, $Res Function(_$LoadingImpl<T>) then) =
      __$$LoadingImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<T, $Res>
    extends _$TripTrackingStateCopyWithImpl<T, $Res, _$LoadingImpl<T>>
    implements _$$LoadingImplCopyWith<T, $Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl<T> _value, $Res Function(_$LoadingImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl<T> implements Loading<T> {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'TripTrackingState<$T>.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() locationPermissionDenied,
    required TResult Function() locationServiceDisabled,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        trackingStarted,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        tripStarted,
    required TResult Function() tripEnded,
    required TResult Function(String message) trackingError,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? locationPermissionDenied,
    TResult? Function()? locationServiceDisabled,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult? Function()? tripEnded,
    TResult? Function(String message)? trackingError,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? locationPermissionDenied,
    TResult Function()? locationServiceDisabled,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult Function()? tripEnded,
    TResult Function(String message)? trackingError,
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
    required TResult Function(Initial<T> value) initial,
    required TResult Function(Loading<T> value) loading,
    required TResult Function(LocationPermissionDenied<T> value)
        locationPermissionDenied,
    required TResult Function(LocationServiceDisabled<T> value)
        locationServiceDisabled,
    required TResult Function(TrackingStarted<T> value) trackingStarted,
    required TResult Function(TripStarted<T> value) tripStarted,
    required TResult Function(TripEnded<T> value) tripEnded,
    required TResult Function(TrackingError<T> value) trackingError,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(Loading<T> value)? loading,
    TResult? Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult? Function(LocationServiceDisabled<T> value)?
        locationServiceDisabled,
    TResult? Function(TrackingStarted<T> value)? trackingStarted,
    TResult? Function(TripStarted<T> value)? tripStarted,
    TResult? Function(TripEnded<T> value)? tripEnded,
    TResult? Function(TrackingError<T> value)? trackingError,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(Loading<T> value)? loading,
    TResult Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult Function(LocationServiceDisabled<T> value)? locationServiceDisabled,
    TResult Function(TrackingStarted<T> value)? trackingStarted,
    TResult Function(TripStarted<T> value)? tripStarted,
    TResult Function(TripEnded<T> value)? tripEnded,
    TResult Function(TrackingError<T> value)? trackingError,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class Loading<T> implements TripTrackingState<T> {
  const factory Loading() = _$LoadingImpl<T>;
}

/// @nodoc
abstract class _$$LocationPermissionDeniedImplCopyWith<T, $Res> {
  factory _$$LocationPermissionDeniedImplCopyWith(
          _$LocationPermissionDeniedImpl<T> value,
          $Res Function(_$LocationPermissionDeniedImpl<T>) then) =
      __$$LocationPermissionDeniedImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$LocationPermissionDeniedImplCopyWithImpl<T, $Res>
    extends _$TripTrackingStateCopyWithImpl<T, $Res,
        _$LocationPermissionDeniedImpl<T>>
    implements _$$LocationPermissionDeniedImplCopyWith<T, $Res> {
  __$$LocationPermissionDeniedImplCopyWithImpl(
      _$LocationPermissionDeniedImpl<T> _value,
      $Res Function(_$LocationPermissionDeniedImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LocationPermissionDeniedImpl<T> implements LocationPermissionDenied<T> {
  const _$LocationPermissionDeniedImpl();

  @override
  String toString() {
    return 'TripTrackingState<$T>.locationPermissionDenied()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationPermissionDeniedImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() locationPermissionDenied,
    required TResult Function() locationServiceDisabled,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        trackingStarted,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        tripStarted,
    required TResult Function() tripEnded,
    required TResult Function(String message) trackingError,
  }) {
    return locationPermissionDenied();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? locationPermissionDenied,
    TResult? Function()? locationServiceDisabled,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult? Function()? tripEnded,
    TResult? Function(String message)? trackingError,
  }) {
    return locationPermissionDenied?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? locationPermissionDenied,
    TResult Function()? locationServiceDisabled,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult Function()? tripEnded,
    TResult Function(String message)? trackingError,
    required TResult orElse(),
  }) {
    if (locationPermissionDenied != null) {
      return locationPermissionDenied();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(Loading<T> value) loading,
    required TResult Function(LocationPermissionDenied<T> value)
        locationPermissionDenied,
    required TResult Function(LocationServiceDisabled<T> value)
        locationServiceDisabled,
    required TResult Function(TrackingStarted<T> value) trackingStarted,
    required TResult Function(TripStarted<T> value) tripStarted,
    required TResult Function(TripEnded<T> value) tripEnded,
    required TResult Function(TrackingError<T> value) trackingError,
  }) {
    return locationPermissionDenied(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(Loading<T> value)? loading,
    TResult? Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult? Function(LocationServiceDisabled<T> value)?
        locationServiceDisabled,
    TResult? Function(TrackingStarted<T> value)? trackingStarted,
    TResult? Function(TripStarted<T> value)? tripStarted,
    TResult? Function(TripEnded<T> value)? tripEnded,
    TResult? Function(TrackingError<T> value)? trackingError,
  }) {
    return locationPermissionDenied?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(Loading<T> value)? loading,
    TResult Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult Function(LocationServiceDisabled<T> value)? locationServiceDisabled,
    TResult Function(TrackingStarted<T> value)? trackingStarted,
    TResult Function(TripStarted<T> value)? tripStarted,
    TResult Function(TripEnded<T> value)? tripEnded,
    TResult Function(TrackingError<T> value)? trackingError,
    required TResult orElse(),
  }) {
    if (locationPermissionDenied != null) {
      return locationPermissionDenied(this);
    }
    return orElse();
  }
}

abstract class LocationPermissionDenied<T> implements TripTrackingState<T> {
  const factory LocationPermissionDenied() = _$LocationPermissionDeniedImpl<T>;
}

/// @nodoc
abstract class _$$LocationServiceDisabledImplCopyWith<T, $Res> {
  factory _$$LocationServiceDisabledImplCopyWith(
          _$LocationServiceDisabledImpl<T> value,
          $Res Function(_$LocationServiceDisabledImpl<T>) then) =
      __$$LocationServiceDisabledImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$LocationServiceDisabledImplCopyWithImpl<T, $Res>
    extends _$TripTrackingStateCopyWithImpl<T, $Res,
        _$LocationServiceDisabledImpl<T>>
    implements _$$LocationServiceDisabledImplCopyWith<T, $Res> {
  __$$LocationServiceDisabledImplCopyWithImpl(
      _$LocationServiceDisabledImpl<T> _value,
      $Res Function(_$LocationServiceDisabledImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LocationServiceDisabledImpl<T> implements LocationServiceDisabled<T> {
  const _$LocationServiceDisabledImpl();

  @override
  String toString() {
    return 'TripTrackingState<$T>.locationServiceDisabled()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationServiceDisabledImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() locationPermissionDenied,
    required TResult Function() locationServiceDisabled,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        trackingStarted,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        tripStarted,
    required TResult Function() tripEnded,
    required TResult Function(String message) trackingError,
  }) {
    return locationServiceDisabled();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? locationPermissionDenied,
    TResult? Function()? locationServiceDisabled,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult? Function()? tripEnded,
    TResult? Function(String message)? trackingError,
  }) {
    return locationServiceDisabled?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? locationPermissionDenied,
    TResult Function()? locationServiceDisabled,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult Function()? tripEnded,
    TResult Function(String message)? trackingError,
    required TResult orElse(),
  }) {
    if (locationServiceDisabled != null) {
      return locationServiceDisabled();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(Loading<T> value) loading,
    required TResult Function(LocationPermissionDenied<T> value)
        locationPermissionDenied,
    required TResult Function(LocationServiceDisabled<T> value)
        locationServiceDisabled,
    required TResult Function(TrackingStarted<T> value) trackingStarted,
    required TResult Function(TripStarted<T> value) tripStarted,
    required TResult Function(TripEnded<T> value) tripEnded,
    required TResult Function(TrackingError<T> value) trackingError,
  }) {
    return locationServiceDisabled(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(Loading<T> value)? loading,
    TResult? Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult? Function(LocationServiceDisabled<T> value)?
        locationServiceDisabled,
    TResult? Function(TrackingStarted<T> value)? trackingStarted,
    TResult? Function(TripStarted<T> value)? tripStarted,
    TResult? Function(TripEnded<T> value)? tripEnded,
    TResult? Function(TrackingError<T> value)? trackingError,
  }) {
    return locationServiceDisabled?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(Loading<T> value)? loading,
    TResult Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult Function(LocationServiceDisabled<T> value)? locationServiceDisabled,
    TResult Function(TrackingStarted<T> value)? trackingStarted,
    TResult Function(TripStarted<T> value)? tripStarted,
    TResult Function(TripEnded<T> value)? tripEnded,
    TResult Function(TrackingError<T> value)? trackingError,
    required TResult orElse(),
  }) {
    if (locationServiceDisabled != null) {
      return locationServiceDisabled(this);
    }
    return orElse();
  }
}

abstract class LocationServiceDisabled<T> implements TripTrackingState<T> {
  const factory LocationServiceDisabled() = _$LocationServiceDisabledImpl<T>;
}

/// @nodoc
abstract class _$$TrackingStartedImplCopyWith<T, $Res> {
  factory _$$TrackingStartedImplCopyWith(_$TrackingStartedImpl<T> value,
          $Res Function(_$TrackingStartedImpl<T>) then) =
      __$$TrackingStartedImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call(
      {Set<Marker> markers, Set<Polyline> polylines, LatLng currentLocation});
}

/// @nodoc
class __$$TrackingStartedImplCopyWithImpl<T, $Res>
    extends _$TripTrackingStateCopyWithImpl<T, $Res, _$TrackingStartedImpl<T>>
    implements _$$TrackingStartedImplCopyWith<T, $Res> {
  __$$TrackingStartedImplCopyWithImpl(_$TrackingStartedImpl<T> _value,
      $Res Function(_$TrackingStartedImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? markers = null,
    Object? polylines = null,
    Object? currentLocation = null,
  }) {
    return _then(_$TrackingStartedImpl<T>(
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      polylines: null == polylines
          ? _value._polylines
          : polylines // ignore: cast_nullable_to_non_nullable
              as Set<Polyline>,
      currentLocation: null == currentLocation
          ? _value.currentLocation
          : currentLocation // ignore: cast_nullable_to_non_nullable
              as LatLng,
    ));
  }
}

/// @nodoc

class _$TrackingStartedImpl<T> implements TrackingStarted<T> {
  const _$TrackingStartedImpl(
      {required final Set<Marker> markers,
      required final Set<Polyline> polylines,
      required this.currentLocation})
      : _markers = markers,
        _polylines = polylines;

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
  final LatLng currentLocation;

  @override
  String toString() {
    return 'TripTrackingState<$T>.trackingStarted(markers: $markers, polylines: $polylines, currentLocation: $currentLocation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrackingStartedImpl<T> &&
            const DeepCollectionEquality().equals(other._markers, _markers) &&
            const DeepCollectionEquality()
                .equals(other._polylines, _polylines) &&
            (identical(other.currentLocation, currentLocation) ||
                other.currentLocation == currentLocation));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_markers),
      const DeepCollectionEquality().hash(_polylines),
      currentLocation);

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrackingStartedImplCopyWith<T, _$TrackingStartedImpl<T>> get copyWith =>
      __$$TrackingStartedImplCopyWithImpl<T, _$TrackingStartedImpl<T>>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() locationPermissionDenied,
    required TResult Function() locationServiceDisabled,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        trackingStarted,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        tripStarted,
    required TResult Function() tripEnded,
    required TResult Function(String message) trackingError,
  }) {
    return trackingStarted(markers, polylines, currentLocation);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? locationPermissionDenied,
    TResult? Function()? locationServiceDisabled,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult? Function()? tripEnded,
    TResult? Function(String message)? trackingError,
  }) {
    return trackingStarted?.call(markers, polylines, currentLocation);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? locationPermissionDenied,
    TResult Function()? locationServiceDisabled,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult Function()? tripEnded,
    TResult Function(String message)? trackingError,
    required TResult orElse(),
  }) {
    if (trackingStarted != null) {
      return trackingStarted(markers, polylines, currentLocation);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(Loading<T> value) loading,
    required TResult Function(LocationPermissionDenied<T> value)
        locationPermissionDenied,
    required TResult Function(LocationServiceDisabled<T> value)
        locationServiceDisabled,
    required TResult Function(TrackingStarted<T> value) trackingStarted,
    required TResult Function(TripStarted<T> value) tripStarted,
    required TResult Function(TripEnded<T> value) tripEnded,
    required TResult Function(TrackingError<T> value) trackingError,
  }) {
    return trackingStarted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(Loading<T> value)? loading,
    TResult? Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult? Function(LocationServiceDisabled<T> value)?
        locationServiceDisabled,
    TResult? Function(TrackingStarted<T> value)? trackingStarted,
    TResult? Function(TripStarted<T> value)? tripStarted,
    TResult? Function(TripEnded<T> value)? tripEnded,
    TResult? Function(TrackingError<T> value)? trackingError,
  }) {
    return trackingStarted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(Loading<T> value)? loading,
    TResult Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult Function(LocationServiceDisabled<T> value)? locationServiceDisabled,
    TResult Function(TrackingStarted<T> value)? trackingStarted,
    TResult Function(TripStarted<T> value)? tripStarted,
    TResult Function(TripEnded<T> value)? tripEnded,
    TResult Function(TrackingError<T> value)? trackingError,
    required TResult orElse(),
  }) {
    if (trackingStarted != null) {
      return trackingStarted(this);
    }
    return orElse();
  }
}

abstract class TrackingStarted<T> implements TripTrackingState<T> {
  const factory TrackingStarted(
      {required final Set<Marker> markers,
      required final Set<Polyline> polylines,
      required final LatLng currentLocation}) = _$TrackingStartedImpl<T>;

  Set<Marker> get markers;
  Set<Polyline> get polylines;
  LatLng get currentLocation;

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrackingStartedImplCopyWith<T, _$TrackingStartedImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TripStartedImplCopyWith<T, $Res> {
  factory _$$TripStartedImplCopyWith(_$TripStartedImpl<T> value,
          $Res Function(_$TripStartedImpl<T>) then) =
      __$$TripStartedImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call(
      {Set<Marker> markers, Set<Polyline> polylines, LatLng currentLocation});
}

/// @nodoc
class __$$TripStartedImplCopyWithImpl<T, $Res>
    extends _$TripTrackingStateCopyWithImpl<T, $Res, _$TripStartedImpl<T>>
    implements _$$TripStartedImplCopyWith<T, $Res> {
  __$$TripStartedImplCopyWithImpl(
      _$TripStartedImpl<T> _value, $Res Function(_$TripStartedImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? markers = null,
    Object? polylines = null,
    Object? currentLocation = null,
  }) {
    return _then(_$TripStartedImpl<T>(
      markers: null == markers
          ? _value._markers
          : markers // ignore: cast_nullable_to_non_nullable
              as Set<Marker>,
      polylines: null == polylines
          ? _value._polylines
          : polylines // ignore: cast_nullable_to_non_nullable
              as Set<Polyline>,
      currentLocation: null == currentLocation
          ? _value.currentLocation
          : currentLocation // ignore: cast_nullable_to_non_nullable
              as LatLng,
    ));
  }
}

/// @nodoc

class _$TripStartedImpl<T> implements TripStarted<T> {
  const _$TripStartedImpl(
      {required final Set<Marker> markers,
      required final Set<Polyline> polylines,
      required this.currentLocation})
      : _markers = markers,
        _polylines = polylines;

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
  final LatLng currentLocation;

  @override
  String toString() {
    return 'TripTrackingState<$T>.tripStarted(markers: $markers, polylines: $polylines, currentLocation: $currentLocation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TripStartedImpl<T> &&
            const DeepCollectionEquality().equals(other._markers, _markers) &&
            const DeepCollectionEquality()
                .equals(other._polylines, _polylines) &&
            (identical(other.currentLocation, currentLocation) ||
                other.currentLocation == currentLocation));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_markers),
      const DeepCollectionEquality().hash(_polylines),
      currentLocation);

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TripStartedImplCopyWith<T, _$TripStartedImpl<T>> get copyWith =>
      __$$TripStartedImplCopyWithImpl<T, _$TripStartedImpl<T>>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() locationPermissionDenied,
    required TResult Function() locationServiceDisabled,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        trackingStarted,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        tripStarted,
    required TResult Function() tripEnded,
    required TResult Function(String message) trackingError,
  }) {
    return tripStarted(markers, polylines, currentLocation);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? locationPermissionDenied,
    TResult? Function()? locationServiceDisabled,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult? Function()? tripEnded,
    TResult? Function(String message)? trackingError,
  }) {
    return tripStarted?.call(markers, polylines, currentLocation);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? locationPermissionDenied,
    TResult Function()? locationServiceDisabled,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult Function()? tripEnded,
    TResult Function(String message)? trackingError,
    required TResult orElse(),
  }) {
    if (tripStarted != null) {
      return tripStarted(markers, polylines, currentLocation);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(Loading<T> value) loading,
    required TResult Function(LocationPermissionDenied<T> value)
        locationPermissionDenied,
    required TResult Function(LocationServiceDisabled<T> value)
        locationServiceDisabled,
    required TResult Function(TrackingStarted<T> value) trackingStarted,
    required TResult Function(TripStarted<T> value) tripStarted,
    required TResult Function(TripEnded<T> value) tripEnded,
    required TResult Function(TrackingError<T> value) trackingError,
  }) {
    return tripStarted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(Loading<T> value)? loading,
    TResult? Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult? Function(LocationServiceDisabled<T> value)?
        locationServiceDisabled,
    TResult? Function(TrackingStarted<T> value)? trackingStarted,
    TResult? Function(TripStarted<T> value)? tripStarted,
    TResult? Function(TripEnded<T> value)? tripEnded,
    TResult? Function(TrackingError<T> value)? trackingError,
  }) {
    return tripStarted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(Loading<T> value)? loading,
    TResult Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult Function(LocationServiceDisabled<T> value)? locationServiceDisabled,
    TResult Function(TrackingStarted<T> value)? trackingStarted,
    TResult Function(TripStarted<T> value)? tripStarted,
    TResult Function(TripEnded<T> value)? tripEnded,
    TResult Function(TrackingError<T> value)? trackingError,
    required TResult orElse(),
  }) {
    if (tripStarted != null) {
      return tripStarted(this);
    }
    return orElse();
  }
}

abstract class TripStarted<T> implements TripTrackingState<T> {
  const factory TripStarted(
      {required final Set<Marker> markers,
      required final Set<Polyline> polylines,
      required final LatLng currentLocation}) = _$TripStartedImpl<T>;

  Set<Marker> get markers;
  Set<Polyline> get polylines;
  LatLng get currentLocation;

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TripStartedImplCopyWith<T, _$TripStartedImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TripEndedImplCopyWith<T, $Res> {
  factory _$$TripEndedImplCopyWith(
          _$TripEndedImpl<T> value, $Res Function(_$TripEndedImpl<T>) then) =
      __$$TripEndedImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$TripEndedImplCopyWithImpl<T, $Res>
    extends _$TripTrackingStateCopyWithImpl<T, $Res, _$TripEndedImpl<T>>
    implements _$$TripEndedImplCopyWith<T, $Res> {
  __$$TripEndedImplCopyWithImpl(
      _$TripEndedImpl<T> _value, $Res Function(_$TripEndedImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TripEndedImpl<T> implements TripEnded<T> {
  const _$TripEndedImpl();

  @override
  String toString() {
    return 'TripTrackingState<$T>.tripEnded()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$TripEndedImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() locationPermissionDenied,
    required TResult Function() locationServiceDisabled,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        trackingStarted,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        tripStarted,
    required TResult Function() tripEnded,
    required TResult Function(String message) trackingError,
  }) {
    return tripEnded();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? locationPermissionDenied,
    TResult? Function()? locationServiceDisabled,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult? Function()? tripEnded,
    TResult? Function(String message)? trackingError,
  }) {
    return tripEnded?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? locationPermissionDenied,
    TResult Function()? locationServiceDisabled,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult Function()? tripEnded,
    TResult Function(String message)? trackingError,
    required TResult orElse(),
  }) {
    if (tripEnded != null) {
      return tripEnded();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(Loading<T> value) loading,
    required TResult Function(LocationPermissionDenied<T> value)
        locationPermissionDenied,
    required TResult Function(LocationServiceDisabled<T> value)
        locationServiceDisabled,
    required TResult Function(TrackingStarted<T> value) trackingStarted,
    required TResult Function(TripStarted<T> value) tripStarted,
    required TResult Function(TripEnded<T> value) tripEnded,
    required TResult Function(TrackingError<T> value) trackingError,
  }) {
    return tripEnded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(Loading<T> value)? loading,
    TResult? Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult? Function(LocationServiceDisabled<T> value)?
        locationServiceDisabled,
    TResult? Function(TrackingStarted<T> value)? trackingStarted,
    TResult? Function(TripStarted<T> value)? tripStarted,
    TResult? Function(TripEnded<T> value)? tripEnded,
    TResult? Function(TrackingError<T> value)? trackingError,
  }) {
    return tripEnded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(Loading<T> value)? loading,
    TResult Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult Function(LocationServiceDisabled<T> value)? locationServiceDisabled,
    TResult Function(TrackingStarted<T> value)? trackingStarted,
    TResult Function(TripStarted<T> value)? tripStarted,
    TResult Function(TripEnded<T> value)? tripEnded,
    TResult Function(TrackingError<T> value)? trackingError,
    required TResult orElse(),
  }) {
    if (tripEnded != null) {
      return tripEnded(this);
    }
    return orElse();
  }
}

abstract class TripEnded<T> implements TripTrackingState<T> {
  const factory TripEnded() = _$TripEndedImpl<T>;
}

/// @nodoc
abstract class _$$TrackingErrorImplCopyWith<T, $Res> {
  factory _$$TrackingErrorImplCopyWith(_$TrackingErrorImpl<T> value,
          $Res Function(_$TrackingErrorImpl<T>) then) =
      __$$TrackingErrorImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$TrackingErrorImplCopyWithImpl<T, $Res>
    extends _$TripTrackingStateCopyWithImpl<T, $Res, _$TrackingErrorImpl<T>>
    implements _$$TrackingErrorImplCopyWith<T, $Res> {
  __$$TrackingErrorImplCopyWithImpl(_$TrackingErrorImpl<T> _value,
      $Res Function(_$TrackingErrorImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$TrackingErrorImpl<T>(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$TrackingErrorImpl<T> implements TrackingError<T> {
  const _$TrackingErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'TripTrackingState<$T>.trackingError(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrackingErrorImpl<T> &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrackingErrorImplCopyWith<T, _$TrackingErrorImpl<T>> get copyWith =>
      __$$TrackingErrorImplCopyWithImpl<T, _$TrackingErrorImpl<T>>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() locationPermissionDenied,
    required TResult Function() locationServiceDisabled,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        trackingStarted,
    required TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)
        tripStarted,
    required TResult Function() tripEnded,
    required TResult Function(String message) trackingError,
  }) {
    return trackingError(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? locationPermissionDenied,
    TResult? Function()? locationServiceDisabled,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult? Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult? Function()? tripEnded,
    TResult? Function(String message)? trackingError,
  }) {
    return trackingError?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? locationPermissionDenied,
    TResult Function()? locationServiceDisabled,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        trackingStarted,
    TResult Function(Set<Marker> markers, Set<Polyline> polylines,
            LatLng currentLocation)?
        tripStarted,
    TResult Function()? tripEnded,
    TResult Function(String message)? trackingError,
    required TResult orElse(),
  }) {
    if (trackingError != null) {
      return trackingError(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(Loading<T> value) loading,
    required TResult Function(LocationPermissionDenied<T> value)
        locationPermissionDenied,
    required TResult Function(LocationServiceDisabled<T> value)
        locationServiceDisabled,
    required TResult Function(TrackingStarted<T> value) trackingStarted,
    required TResult Function(TripStarted<T> value) tripStarted,
    required TResult Function(TripEnded<T> value) tripEnded,
    required TResult Function(TrackingError<T> value) trackingError,
  }) {
    return trackingError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(Loading<T> value)? loading,
    TResult? Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult? Function(LocationServiceDisabled<T> value)?
        locationServiceDisabled,
    TResult? Function(TrackingStarted<T> value)? trackingStarted,
    TResult? Function(TripStarted<T> value)? tripStarted,
    TResult? Function(TripEnded<T> value)? tripEnded,
    TResult? Function(TrackingError<T> value)? trackingError,
  }) {
    return trackingError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(Loading<T> value)? loading,
    TResult Function(LocationPermissionDenied<T> value)?
        locationPermissionDenied,
    TResult Function(LocationServiceDisabled<T> value)? locationServiceDisabled,
    TResult Function(TrackingStarted<T> value)? trackingStarted,
    TResult Function(TripStarted<T> value)? tripStarted,
    TResult Function(TripEnded<T> value)? tripEnded,
    TResult Function(TrackingError<T> value)? trackingError,
    required TResult orElse(),
  }) {
    if (trackingError != null) {
      return trackingError(this);
    }
    return orElse();
  }
}

abstract class TrackingError<T> implements TripTrackingState<T> {
  const factory TrackingError(final String message) = _$TrackingErrorImpl<T>;

  String get message;

  /// Create a copy of TripTrackingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrackingErrorImplCopyWith<T, _$TrackingErrorImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
