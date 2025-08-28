// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_map_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LocationMapState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() locationMapLoading,
    required TResult Function(LatLng position, bool isGpsEnable)
        locationMapLoaded,
    required TResult Function(String message) locationMapError,
    required TResult Function(String locaion, LatLng latLng) changeLocation,
    required TResult Function() saveTrainerLocationLoading,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveTrainerLocationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        saveTrainerLocationError,
    required TResult Function(String message) locationPermissionError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? locationMapLoading,
    TResult? Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult? Function(String message)? locationMapError,
    TResult? Function(String locaion, LatLng latLng)? changeLocation,
    TResult? Function()? saveTrainerLocationLoading,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult? Function(String message)? locationPermissionError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? locationMapLoading,
    TResult Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult Function(String message)? locationMapError,
    TResult Function(String locaion, LatLng latLng)? changeLocation,
    TResult Function()? saveTrainerLocationLoading,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult Function(String message)? locationPermissionError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(LocationMapLoading value) locationMapLoading,
    required TResult Function(LocationMapLoaded value) locationMapLoaded,
    required TResult Function(LocationMapError value) locationMapError,
    required TResult Function(LocationChanged value) changeLocation,
    required TResult Function(TrainerLocationLoading value)
        saveTrainerLocationLoading,
    required TResult Function(TrainerLocationSuccess value)
        saveTrainerLocationSuccess,
    required TResult Function(TrainerLocationError value)
        saveTrainerLocationError,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(LocationMapLoading value)? locationMapLoading,
    TResult? Function(LocationMapLoaded value)? locationMapLoaded,
    TResult? Function(LocationMapError value)? locationMapError,
    TResult? Function(LocationChanged value)? changeLocation,
    TResult? Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult? Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult? Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(LocationMapLoading value)? locationMapLoading,
    TResult Function(LocationMapLoaded value)? locationMapLoaded,
    TResult Function(LocationMapError value)? locationMapError,
    TResult Function(LocationChanged value)? changeLocation,
    TResult Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationMapStateCopyWith<$Res> {
  factory $LocationMapStateCopyWith(
          LocationMapState value, $Res Function(LocationMapState) then) =
      _$LocationMapStateCopyWithImpl<$Res, LocationMapState>;
}

/// @nodoc
class _$LocationMapStateCopyWithImpl<$Res, $Val extends LocationMapState>
    implements $LocationMapStateCopyWith<$Res> {
  _$LocationMapStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationMapState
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
    extends _$LocationMapStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'LocationMapState.initial()';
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
    required TResult Function() locationMapLoading,
    required TResult Function(LatLng position, bool isGpsEnable)
        locationMapLoaded,
    required TResult Function(String message) locationMapError,
    required TResult Function(String locaion, LatLng latLng) changeLocation,
    required TResult Function() saveTrainerLocationLoading,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveTrainerLocationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        saveTrainerLocationError,
    required TResult Function(String message) locationPermissionError,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? locationMapLoading,
    TResult? Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult? Function(String message)? locationMapError,
    TResult? Function(String locaion, LatLng latLng)? changeLocation,
    TResult? Function()? saveTrainerLocationLoading,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult? Function(String message)? locationPermissionError,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? locationMapLoading,
    TResult Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult Function(String message)? locationMapError,
    TResult Function(String locaion, LatLng latLng)? changeLocation,
    TResult Function()? saveTrainerLocationLoading,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult Function(String message)? locationPermissionError,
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
    required TResult Function(LocationMapLoading value) locationMapLoading,
    required TResult Function(LocationMapLoaded value) locationMapLoaded,
    required TResult Function(LocationMapError value) locationMapError,
    required TResult Function(LocationChanged value) changeLocation,
    required TResult Function(TrainerLocationLoading value)
        saveTrainerLocationLoading,
    required TResult Function(TrainerLocationSuccess value)
        saveTrainerLocationSuccess,
    required TResult Function(TrainerLocationError value)
        saveTrainerLocationError,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(LocationMapLoading value)? locationMapLoading,
    TResult? Function(LocationMapLoaded value)? locationMapLoaded,
    TResult? Function(LocationMapError value)? locationMapError,
    TResult? Function(LocationChanged value)? changeLocation,
    TResult? Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult? Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult? Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(LocationMapLoading value)? locationMapLoading,
    TResult Function(LocationMapLoaded value)? locationMapLoaded,
    TResult Function(LocationMapError value)? locationMapError,
    TResult Function(LocationChanged value)? changeLocation,
    TResult Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class Initial implements LocationMapState {
  const factory Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LocationMapLoadingImplCopyWith<$Res> {
  factory _$$LocationMapLoadingImplCopyWith(_$LocationMapLoadingImpl value,
          $Res Function(_$LocationMapLoadingImpl) then) =
      __$$LocationMapLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LocationMapLoadingImplCopyWithImpl<$Res>
    extends _$LocationMapStateCopyWithImpl<$Res, _$LocationMapLoadingImpl>
    implements _$$LocationMapLoadingImplCopyWith<$Res> {
  __$$LocationMapLoadingImplCopyWithImpl(_$LocationMapLoadingImpl _value,
      $Res Function(_$LocationMapLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LocationMapLoadingImpl implements LocationMapLoading {
  const _$LocationMapLoadingImpl();

  @override
  String toString() {
    return 'LocationMapState.locationMapLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LocationMapLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() locationMapLoading,
    required TResult Function(LatLng position, bool isGpsEnable)
        locationMapLoaded,
    required TResult Function(String message) locationMapError,
    required TResult Function(String locaion, LatLng latLng) changeLocation,
    required TResult Function() saveTrainerLocationLoading,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveTrainerLocationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        saveTrainerLocationError,
    required TResult Function(String message) locationPermissionError,
  }) {
    return locationMapLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? locationMapLoading,
    TResult? Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult? Function(String message)? locationMapError,
    TResult? Function(String locaion, LatLng latLng)? changeLocation,
    TResult? Function()? saveTrainerLocationLoading,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult? Function(String message)? locationPermissionError,
  }) {
    return locationMapLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? locationMapLoading,
    TResult Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult Function(String message)? locationMapError,
    TResult Function(String locaion, LatLng latLng)? changeLocation,
    TResult Function()? saveTrainerLocationLoading,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult Function(String message)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (locationMapLoading != null) {
      return locationMapLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(LocationMapLoading value) locationMapLoading,
    required TResult Function(LocationMapLoaded value) locationMapLoaded,
    required TResult Function(LocationMapError value) locationMapError,
    required TResult Function(LocationChanged value) changeLocation,
    required TResult Function(TrainerLocationLoading value)
        saveTrainerLocationLoading,
    required TResult Function(TrainerLocationSuccess value)
        saveTrainerLocationSuccess,
    required TResult Function(TrainerLocationError value)
        saveTrainerLocationError,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
  }) {
    return locationMapLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(LocationMapLoading value)? locationMapLoading,
    TResult? Function(LocationMapLoaded value)? locationMapLoaded,
    TResult? Function(LocationMapError value)? locationMapError,
    TResult? Function(LocationChanged value)? changeLocation,
    TResult? Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult? Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult? Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
  }) {
    return locationMapLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(LocationMapLoading value)? locationMapLoading,
    TResult Function(LocationMapLoaded value)? locationMapLoaded,
    TResult Function(LocationMapError value)? locationMapError,
    TResult Function(LocationChanged value)? changeLocation,
    TResult Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (locationMapLoading != null) {
      return locationMapLoading(this);
    }
    return orElse();
  }
}

abstract class LocationMapLoading implements LocationMapState {
  const factory LocationMapLoading() = _$LocationMapLoadingImpl;
}

/// @nodoc
abstract class _$$LocationMapLoadedImplCopyWith<$Res> {
  factory _$$LocationMapLoadedImplCopyWith(_$LocationMapLoadedImpl value,
          $Res Function(_$LocationMapLoadedImpl) then) =
      __$$LocationMapLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({LatLng position, bool isGpsEnable});
}

/// @nodoc
class __$$LocationMapLoadedImplCopyWithImpl<$Res>
    extends _$LocationMapStateCopyWithImpl<$Res, _$LocationMapLoadedImpl>
    implements _$$LocationMapLoadedImplCopyWith<$Res> {
  __$$LocationMapLoadedImplCopyWithImpl(_$LocationMapLoadedImpl _value,
      $Res Function(_$LocationMapLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? position = null,
    Object? isGpsEnable = null,
  }) {
    return _then(_$LocationMapLoadedImpl(
      null == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as LatLng,
      null == isGpsEnable
          ? _value.isGpsEnable
          : isGpsEnable // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$LocationMapLoadedImpl implements LocationMapLoaded {
  const _$LocationMapLoadedImpl(this.position, this.isGpsEnable);

  @override
  final LatLng position;
  @override
  final bool isGpsEnable;

  @override
  String toString() {
    return 'LocationMapState.locationMapLoaded(position: $position, isGpsEnable: $isGpsEnable)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationMapLoadedImpl &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.isGpsEnable, isGpsEnable) ||
                other.isGpsEnable == isGpsEnable));
  }

  @override
  int get hashCode => Object.hash(runtimeType, position, isGpsEnable);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationMapLoadedImplCopyWith<_$LocationMapLoadedImpl> get copyWith =>
      __$$LocationMapLoadedImplCopyWithImpl<_$LocationMapLoadedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() locationMapLoading,
    required TResult Function(LatLng position, bool isGpsEnable)
        locationMapLoaded,
    required TResult Function(String message) locationMapError,
    required TResult Function(String locaion, LatLng latLng) changeLocation,
    required TResult Function() saveTrainerLocationLoading,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveTrainerLocationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        saveTrainerLocationError,
    required TResult Function(String message) locationPermissionError,
  }) {
    return locationMapLoaded(position, isGpsEnable);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? locationMapLoading,
    TResult? Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult? Function(String message)? locationMapError,
    TResult? Function(String locaion, LatLng latLng)? changeLocation,
    TResult? Function()? saveTrainerLocationLoading,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult? Function(String message)? locationPermissionError,
  }) {
    return locationMapLoaded?.call(position, isGpsEnable);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? locationMapLoading,
    TResult Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult Function(String message)? locationMapError,
    TResult Function(String locaion, LatLng latLng)? changeLocation,
    TResult Function()? saveTrainerLocationLoading,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult Function(String message)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (locationMapLoaded != null) {
      return locationMapLoaded(position, isGpsEnable);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(LocationMapLoading value) locationMapLoading,
    required TResult Function(LocationMapLoaded value) locationMapLoaded,
    required TResult Function(LocationMapError value) locationMapError,
    required TResult Function(LocationChanged value) changeLocation,
    required TResult Function(TrainerLocationLoading value)
        saveTrainerLocationLoading,
    required TResult Function(TrainerLocationSuccess value)
        saveTrainerLocationSuccess,
    required TResult Function(TrainerLocationError value)
        saveTrainerLocationError,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
  }) {
    return locationMapLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(LocationMapLoading value)? locationMapLoading,
    TResult? Function(LocationMapLoaded value)? locationMapLoaded,
    TResult? Function(LocationMapError value)? locationMapError,
    TResult? Function(LocationChanged value)? changeLocation,
    TResult? Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult? Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult? Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
  }) {
    return locationMapLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(LocationMapLoading value)? locationMapLoading,
    TResult Function(LocationMapLoaded value)? locationMapLoaded,
    TResult Function(LocationMapError value)? locationMapError,
    TResult Function(LocationChanged value)? changeLocation,
    TResult Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (locationMapLoaded != null) {
      return locationMapLoaded(this);
    }
    return orElse();
  }
}

abstract class LocationMapLoaded implements LocationMapState {
  const factory LocationMapLoaded(
      final LatLng position, final bool isGpsEnable) = _$LocationMapLoadedImpl;

  LatLng get position;
  bool get isGpsEnable;

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationMapLoadedImplCopyWith<_$LocationMapLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LocationMapErrorImplCopyWith<$Res> {
  factory _$$LocationMapErrorImplCopyWith(_$LocationMapErrorImpl value,
          $Res Function(_$LocationMapErrorImpl) then) =
      __$$LocationMapErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$LocationMapErrorImplCopyWithImpl<$Res>
    extends _$LocationMapStateCopyWithImpl<$Res, _$LocationMapErrorImpl>
    implements _$$LocationMapErrorImplCopyWith<$Res> {
  __$$LocationMapErrorImplCopyWithImpl(_$LocationMapErrorImpl _value,
      $Res Function(_$LocationMapErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$LocationMapErrorImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$LocationMapErrorImpl implements LocationMapError {
  const _$LocationMapErrorImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'LocationMapState.locationMapError(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationMapErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationMapErrorImplCopyWith<_$LocationMapErrorImpl> get copyWith =>
      __$$LocationMapErrorImplCopyWithImpl<_$LocationMapErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() locationMapLoading,
    required TResult Function(LatLng position, bool isGpsEnable)
        locationMapLoaded,
    required TResult Function(String message) locationMapError,
    required TResult Function(String locaion, LatLng latLng) changeLocation,
    required TResult Function() saveTrainerLocationLoading,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveTrainerLocationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        saveTrainerLocationError,
    required TResult Function(String message) locationPermissionError,
  }) {
    return locationMapError(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? locationMapLoading,
    TResult? Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult? Function(String message)? locationMapError,
    TResult? Function(String locaion, LatLng latLng)? changeLocation,
    TResult? Function()? saveTrainerLocationLoading,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult? Function(String message)? locationPermissionError,
  }) {
    return locationMapError?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? locationMapLoading,
    TResult Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult Function(String message)? locationMapError,
    TResult Function(String locaion, LatLng latLng)? changeLocation,
    TResult Function()? saveTrainerLocationLoading,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult Function(String message)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (locationMapError != null) {
      return locationMapError(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(LocationMapLoading value) locationMapLoading,
    required TResult Function(LocationMapLoaded value) locationMapLoaded,
    required TResult Function(LocationMapError value) locationMapError,
    required TResult Function(LocationChanged value) changeLocation,
    required TResult Function(TrainerLocationLoading value)
        saveTrainerLocationLoading,
    required TResult Function(TrainerLocationSuccess value)
        saveTrainerLocationSuccess,
    required TResult Function(TrainerLocationError value)
        saveTrainerLocationError,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
  }) {
    return locationMapError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(LocationMapLoading value)? locationMapLoading,
    TResult? Function(LocationMapLoaded value)? locationMapLoaded,
    TResult? Function(LocationMapError value)? locationMapError,
    TResult? Function(LocationChanged value)? changeLocation,
    TResult? Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult? Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult? Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
  }) {
    return locationMapError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(LocationMapLoading value)? locationMapLoading,
    TResult Function(LocationMapLoaded value)? locationMapLoaded,
    TResult Function(LocationMapError value)? locationMapError,
    TResult Function(LocationChanged value)? changeLocation,
    TResult Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (locationMapError != null) {
      return locationMapError(this);
    }
    return orElse();
  }
}

abstract class LocationMapError implements LocationMapState {
  const factory LocationMapError(final String message) = _$LocationMapErrorImpl;

  String get message;

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationMapErrorImplCopyWith<_$LocationMapErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LocationChangedImplCopyWith<$Res> {
  factory _$$LocationChangedImplCopyWith(_$LocationChangedImpl value,
          $Res Function(_$LocationChangedImpl) then) =
      __$$LocationChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String locaion, LatLng latLng});
}

/// @nodoc
class __$$LocationChangedImplCopyWithImpl<$Res>
    extends _$LocationMapStateCopyWithImpl<$Res, _$LocationChangedImpl>
    implements _$$LocationChangedImplCopyWith<$Res> {
  __$$LocationChangedImplCopyWithImpl(
      _$LocationChangedImpl _value, $Res Function(_$LocationChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locaion = null,
    Object? latLng = null,
  }) {
    return _then(_$LocationChangedImpl(
      null == locaion
          ? _value.locaion
          : locaion // ignore: cast_nullable_to_non_nullable
              as String,
      null == latLng
          ? _value.latLng
          : latLng // ignore: cast_nullable_to_non_nullable
              as LatLng,
    ));
  }
}

/// @nodoc

class _$LocationChangedImpl implements LocationChanged {
  const _$LocationChangedImpl(this.locaion, this.latLng);

  @override
  final String locaion;
  @override
  final LatLng latLng;

  @override
  String toString() {
    return 'LocationMapState.changeLocation(locaion: $locaion, latLng: $latLng)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationChangedImpl &&
            (identical(other.locaion, locaion) || other.locaion == locaion) &&
            (identical(other.latLng, latLng) || other.latLng == latLng));
  }

  @override
  int get hashCode => Object.hash(runtimeType, locaion, latLng);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationChangedImplCopyWith<_$LocationChangedImpl> get copyWith =>
      __$$LocationChangedImplCopyWithImpl<_$LocationChangedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() locationMapLoading,
    required TResult Function(LatLng position, bool isGpsEnable)
        locationMapLoaded,
    required TResult Function(String message) locationMapError,
    required TResult Function(String locaion, LatLng latLng) changeLocation,
    required TResult Function() saveTrainerLocationLoading,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveTrainerLocationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        saveTrainerLocationError,
    required TResult Function(String message) locationPermissionError,
  }) {
    return changeLocation(locaion, latLng);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? locationMapLoading,
    TResult? Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult? Function(String message)? locationMapError,
    TResult? Function(String locaion, LatLng latLng)? changeLocation,
    TResult? Function()? saveTrainerLocationLoading,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult? Function(String message)? locationPermissionError,
  }) {
    return changeLocation?.call(locaion, latLng);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? locationMapLoading,
    TResult Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult Function(String message)? locationMapError,
    TResult Function(String locaion, LatLng latLng)? changeLocation,
    TResult Function()? saveTrainerLocationLoading,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult Function(String message)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (changeLocation != null) {
      return changeLocation(locaion, latLng);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(LocationMapLoading value) locationMapLoading,
    required TResult Function(LocationMapLoaded value) locationMapLoaded,
    required TResult Function(LocationMapError value) locationMapError,
    required TResult Function(LocationChanged value) changeLocation,
    required TResult Function(TrainerLocationLoading value)
        saveTrainerLocationLoading,
    required TResult Function(TrainerLocationSuccess value)
        saveTrainerLocationSuccess,
    required TResult Function(TrainerLocationError value)
        saveTrainerLocationError,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
  }) {
    return changeLocation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(LocationMapLoading value)? locationMapLoading,
    TResult? Function(LocationMapLoaded value)? locationMapLoaded,
    TResult? Function(LocationMapError value)? locationMapError,
    TResult? Function(LocationChanged value)? changeLocation,
    TResult? Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult? Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult? Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
  }) {
    return changeLocation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(LocationMapLoading value)? locationMapLoading,
    TResult Function(LocationMapLoaded value)? locationMapLoaded,
    TResult Function(LocationMapError value)? locationMapError,
    TResult Function(LocationChanged value)? changeLocation,
    TResult Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (changeLocation != null) {
      return changeLocation(this);
    }
    return orElse();
  }
}

abstract class LocationChanged implements LocationMapState {
  const factory LocationChanged(final String locaion, final LatLng latLng) =
      _$LocationChangedImpl;

  String get locaion;
  LatLng get latLng;

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationChangedImplCopyWith<_$LocationChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TrainerLocationLoadingImplCopyWith<$Res> {
  factory _$$TrainerLocationLoadingImplCopyWith(
          _$TrainerLocationLoadingImpl value,
          $Res Function(_$TrainerLocationLoadingImpl) then) =
      __$$TrainerLocationLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$TrainerLocationLoadingImplCopyWithImpl<$Res>
    extends _$LocationMapStateCopyWithImpl<$Res, _$TrainerLocationLoadingImpl>
    implements _$$TrainerLocationLoadingImplCopyWith<$Res> {
  __$$TrainerLocationLoadingImplCopyWithImpl(
      _$TrainerLocationLoadingImpl _value,
      $Res Function(_$TrainerLocationLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TrainerLocationLoadingImpl implements TrainerLocationLoading {
  const _$TrainerLocationLoadingImpl();

  @override
  String toString() {
    return 'LocationMapState.saveTrainerLocationLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainerLocationLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() locationMapLoading,
    required TResult Function(LatLng position, bool isGpsEnable)
        locationMapLoaded,
    required TResult Function(String message) locationMapError,
    required TResult Function(String locaion, LatLng latLng) changeLocation,
    required TResult Function() saveTrainerLocationLoading,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveTrainerLocationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        saveTrainerLocationError,
    required TResult Function(String message) locationPermissionError,
  }) {
    return saveTrainerLocationLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? locationMapLoading,
    TResult? Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult? Function(String message)? locationMapError,
    TResult? Function(String locaion, LatLng latLng)? changeLocation,
    TResult? Function()? saveTrainerLocationLoading,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult? Function(String message)? locationPermissionError,
  }) {
    return saveTrainerLocationLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? locationMapLoading,
    TResult Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult Function(String message)? locationMapError,
    TResult Function(String locaion, LatLng latLng)? changeLocation,
    TResult Function()? saveTrainerLocationLoading,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult Function(String message)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (saveTrainerLocationLoading != null) {
      return saveTrainerLocationLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(LocationMapLoading value) locationMapLoading,
    required TResult Function(LocationMapLoaded value) locationMapLoaded,
    required TResult Function(LocationMapError value) locationMapError,
    required TResult Function(LocationChanged value) changeLocation,
    required TResult Function(TrainerLocationLoading value)
        saveTrainerLocationLoading,
    required TResult Function(TrainerLocationSuccess value)
        saveTrainerLocationSuccess,
    required TResult Function(TrainerLocationError value)
        saveTrainerLocationError,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
  }) {
    return saveTrainerLocationLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(LocationMapLoading value)? locationMapLoading,
    TResult? Function(LocationMapLoaded value)? locationMapLoaded,
    TResult? Function(LocationMapError value)? locationMapError,
    TResult? Function(LocationChanged value)? changeLocation,
    TResult? Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult? Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult? Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
  }) {
    return saveTrainerLocationLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(LocationMapLoading value)? locationMapLoading,
    TResult Function(LocationMapLoaded value)? locationMapLoaded,
    TResult Function(LocationMapError value)? locationMapError,
    TResult Function(LocationChanged value)? changeLocation,
    TResult Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (saveTrainerLocationLoading != null) {
      return saveTrainerLocationLoading(this);
    }
    return orElse();
  }
}

abstract class TrainerLocationLoading implements LocationMapState {
  const factory TrainerLocationLoading() = _$TrainerLocationLoadingImpl;
}

/// @nodoc
abstract class _$$TrainerLocationSuccessImplCopyWith<$Res> {
  factory _$$TrainerLocationSuccessImplCopyWith(
          _$TrainerLocationSuccessImpl value,
          $Res Function(_$TrainerLocationSuccessImpl) then) =
      __$$TrainerLocationSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({NearestTrainersResponse nearestTrainersResponse});
}

/// @nodoc
class __$$TrainerLocationSuccessImplCopyWithImpl<$Res>
    extends _$LocationMapStateCopyWithImpl<$Res, _$TrainerLocationSuccessImpl>
    implements _$$TrainerLocationSuccessImplCopyWith<$Res> {
  __$$TrainerLocationSuccessImplCopyWithImpl(
      _$TrainerLocationSuccessImpl _value,
      $Res Function(_$TrainerLocationSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nearestTrainersResponse = null,
  }) {
    return _then(_$TrainerLocationSuccessImpl(
      null == nearestTrainersResponse
          ? _value.nearestTrainersResponse
          : nearestTrainersResponse // ignore: cast_nullable_to_non_nullable
              as NearestTrainersResponse,
    ));
  }
}

/// @nodoc

class _$TrainerLocationSuccessImpl implements TrainerLocationSuccess {
  const _$TrainerLocationSuccessImpl(this.nearestTrainersResponse);

  @override
  final NearestTrainersResponse nearestTrainersResponse;

  @override
  String toString() {
    return 'LocationMapState.saveTrainerLocationSuccess(nearestTrainersResponse: $nearestTrainersResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainerLocationSuccessImpl &&
            (identical(
                    other.nearestTrainersResponse, nearestTrainersResponse) ||
                other.nearestTrainersResponse == nearestTrainersResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, nearestTrainersResponse);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrainerLocationSuccessImplCopyWith<_$TrainerLocationSuccessImpl>
      get copyWith => __$$TrainerLocationSuccessImplCopyWithImpl<
          _$TrainerLocationSuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() locationMapLoading,
    required TResult Function(LatLng position, bool isGpsEnable)
        locationMapLoaded,
    required TResult Function(String message) locationMapError,
    required TResult Function(String locaion, LatLng latLng) changeLocation,
    required TResult Function() saveTrainerLocationLoading,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveTrainerLocationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        saveTrainerLocationError,
    required TResult Function(String message) locationPermissionError,
  }) {
    return saveTrainerLocationSuccess(nearestTrainersResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? locationMapLoading,
    TResult? Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult? Function(String message)? locationMapError,
    TResult? Function(String locaion, LatLng latLng)? changeLocation,
    TResult? Function()? saveTrainerLocationLoading,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult? Function(String message)? locationPermissionError,
  }) {
    return saveTrainerLocationSuccess?.call(nearestTrainersResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? locationMapLoading,
    TResult Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult Function(String message)? locationMapError,
    TResult Function(String locaion, LatLng latLng)? changeLocation,
    TResult Function()? saveTrainerLocationLoading,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult Function(String message)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (saveTrainerLocationSuccess != null) {
      return saveTrainerLocationSuccess(nearestTrainersResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(LocationMapLoading value) locationMapLoading,
    required TResult Function(LocationMapLoaded value) locationMapLoaded,
    required TResult Function(LocationMapError value) locationMapError,
    required TResult Function(LocationChanged value) changeLocation,
    required TResult Function(TrainerLocationLoading value)
        saveTrainerLocationLoading,
    required TResult Function(TrainerLocationSuccess value)
        saveTrainerLocationSuccess,
    required TResult Function(TrainerLocationError value)
        saveTrainerLocationError,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
  }) {
    return saveTrainerLocationSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(LocationMapLoading value)? locationMapLoading,
    TResult? Function(LocationMapLoaded value)? locationMapLoaded,
    TResult? Function(LocationMapError value)? locationMapError,
    TResult? Function(LocationChanged value)? changeLocation,
    TResult? Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult? Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult? Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
  }) {
    return saveTrainerLocationSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(LocationMapLoading value)? locationMapLoading,
    TResult Function(LocationMapLoaded value)? locationMapLoaded,
    TResult Function(LocationMapError value)? locationMapError,
    TResult Function(LocationChanged value)? changeLocation,
    TResult Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (saveTrainerLocationSuccess != null) {
      return saveTrainerLocationSuccess(this);
    }
    return orElse();
  }
}

abstract class TrainerLocationSuccess implements LocationMapState {
  const factory TrainerLocationSuccess(
          final NearestTrainersResponse nearestTrainersResponse) =
      _$TrainerLocationSuccessImpl;

  NearestTrainersResponse get nearestTrainersResponse;

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrainerLocationSuccessImplCopyWith<_$TrainerLocationSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TrainerLocationErrorImplCopyWith<$Res> {
  factory _$$TrainerLocationErrorImplCopyWith(_$TrainerLocationErrorImpl value,
          $Res Function(_$TrainerLocationErrorImpl) then) =
      __$$TrainerLocationErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ApiErrorModel apiErrorModel});
}

/// @nodoc
class __$$TrainerLocationErrorImplCopyWithImpl<$Res>
    extends _$LocationMapStateCopyWithImpl<$Res, _$TrainerLocationErrorImpl>
    implements _$$TrainerLocationErrorImplCopyWith<$Res> {
  __$$TrainerLocationErrorImplCopyWithImpl(_$TrainerLocationErrorImpl _value,
      $Res Function(_$TrainerLocationErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiErrorModel = null,
  }) {
    return _then(_$TrainerLocationErrorImpl(
      null == apiErrorModel
          ? _value.apiErrorModel
          : apiErrorModel // ignore: cast_nullable_to_non_nullable
              as ApiErrorModel,
    ));
  }
}

/// @nodoc

class _$TrainerLocationErrorImpl implements TrainerLocationError {
  const _$TrainerLocationErrorImpl(this.apiErrorModel);

  @override
  final ApiErrorModel apiErrorModel;

  @override
  String toString() {
    return 'LocationMapState.saveTrainerLocationError(apiErrorModel: $apiErrorModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainerLocationErrorImpl &&
            (identical(other.apiErrorModel, apiErrorModel) ||
                other.apiErrorModel == apiErrorModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, apiErrorModel);

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrainerLocationErrorImplCopyWith<_$TrainerLocationErrorImpl>
      get copyWith =>
          __$$TrainerLocationErrorImplCopyWithImpl<_$TrainerLocationErrorImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() locationMapLoading,
    required TResult Function(LatLng position, bool isGpsEnable)
        locationMapLoaded,
    required TResult Function(String message) locationMapError,
    required TResult Function(String locaion, LatLng latLng) changeLocation,
    required TResult Function() saveTrainerLocationLoading,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveTrainerLocationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        saveTrainerLocationError,
    required TResult Function(String message) locationPermissionError,
  }) {
    return saveTrainerLocationError(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? locationMapLoading,
    TResult? Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult? Function(String message)? locationMapError,
    TResult? Function(String locaion, LatLng latLng)? changeLocation,
    TResult? Function()? saveTrainerLocationLoading,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult? Function(String message)? locationPermissionError,
  }) {
    return saveTrainerLocationError?.call(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? locationMapLoading,
    TResult Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult Function(String message)? locationMapError,
    TResult Function(String locaion, LatLng latLng)? changeLocation,
    TResult Function()? saveTrainerLocationLoading,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult Function(String message)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (saveTrainerLocationError != null) {
      return saveTrainerLocationError(apiErrorModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial value) initial,
    required TResult Function(LocationMapLoading value) locationMapLoading,
    required TResult Function(LocationMapLoaded value) locationMapLoaded,
    required TResult Function(LocationMapError value) locationMapError,
    required TResult Function(LocationChanged value) changeLocation,
    required TResult Function(TrainerLocationLoading value)
        saveTrainerLocationLoading,
    required TResult Function(TrainerLocationSuccess value)
        saveTrainerLocationSuccess,
    required TResult Function(TrainerLocationError value)
        saveTrainerLocationError,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
  }) {
    return saveTrainerLocationError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(LocationMapLoading value)? locationMapLoading,
    TResult? Function(LocationMapLoaded value)? locationMapLoaded,
    TResult? Function(LocationMapError value)? locationMapError,
    TResult? Function(LocationChanged value)? changeLocation,
    TResult? Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult? Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult? Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
  }) {
    return saveTrainerLocationError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(LocationMapLoading value)? locationMapLoading,
    TResult Function(LocationMapLoaded value)? locationMapLoaded,
    TResult Function(LocationMapError value)? locationMapError,
    TResult Function(LocationChanged value)? changeLocation,
    TResult Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (saveTrainerLocationError != null) {
      return saveTrainerLocationError(this);
    }
    return orElse();
  }
}

abstract class TrainerLocationError implements LocationMapState {
  const factory TrainerLocationError(final ApiErrorModel apiErrorModel) =
      _$TrainerLocationErrorImpl;

  ApiErrorModel get apiErrorModel;

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrainerLocationErrorImplCopyWith<_$TrainerLocationErrorImpl>
      get copyWith => throw _privateConstructorUsedError;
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
    extends _$LocationMapStateCopyWithImpl<$Res, _$LocationPermissionErrorImpl>
    implements _$$LocationPermissionErrorImplCopyWith<$Res> {
  __$$LocationPermissionErrorImplCopyWithImpl(
      _$LocationPermissionErrorImpl _value,
      $Res Function(_$LocationPermissionErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationMapState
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
    return 'LocationMapState.locationPermissionError(message: $message)';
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

  /// Create a copy of LocationMapState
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
    required TResult Function() locationMapLoading,
    required TResult Function(LatLng position, bool isGpsEnable)
        locationMapLoaded,
    required TResult Function(String message) locationMapError,
    required TResult Function(String locaion, LatLng latLng) changeLocation,
    required TResult Function() saveTrainerLocationLoading,
    required TResult Function(NearestTrainersResponse nearestTrainersResponse)
        saveTrainerLocationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        saveTrainerLocationError,
    required TResult Function(String message) locationPermissionError,
  }) {
    return locationPermissionError(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? locationMapLoading,
    TResult? Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult? Function(String message)? locationMapError,
    TResult? Function(String locaion, LatLng latLng)? changeLocation,
    TResult? Function()? saveTrainerLocationLoading,
    TResult? Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult? Function(String message)? locationPermissionError,
  }) {
    return locationPermissionError?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? locationMapLoading,
    TResult Function(LatLng position, bool isGpsEnable)? locationMapLoaded,
    TResult Function(String message)? locationMapError,
    TResult Function(String locaion, LatLng latLng)? changeLocation,
    TResult Function()? saveTrainerLocationLoading,
    TResult Function(NearestTrainersResponse nearestTrainersResponse)?
        saveTrainerLocationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? saveTrainerLocationError,
    TResult Function(String message)? locationPermissionError,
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
    required TResult Function(LocationMapLoading value) locationMapLoading,
    required TResult Function(LocationMapLoaded value) locationMapLoaded,
    required TResult Function(LocationMapError value) locationMapError,
    required TResult Function(LocationChanged value) changeLocation,
    required TResult Function(TrainerLocationLoading value)
        saveTrainerLocationLoading,
    required TResult Function(TrainerLocationSuccess value)
        saveTrainerLocationSuccess,
    required TResult Function(TrainerLocationError value)
        saveTrainerLocationError,
    required TResult Function(LocationPermissionError value)
        locationPermissionError,
  }) {
    return locationPermissionError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial value)? initial,
    TResult? Function(LocationMapLoading value)? locationMapLoading,
    TResult? Function(LocationMapLoaded value)? locationMapLoaded,
    TResult? Function(LocationMapError value)? locationMapError,
    TResult? Function(LocationChanged value)? changeLocation,
    TResult? Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult? Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult? Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult? Function(LocationPermissionError value)? locationPermissionError,
  }) {
    return locationPermissionError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial value)? initial,
    TResult Function(LocationMapLoading value)? locationMapLoading,
    TResult Function(LocationMapLoaded value)? locationMapLoaded,
    TResult Function(LocationMapError value)? locationMapError,
    TResult Function(LocationChanged value)? changeLocation,
    TResult Function(TrainerLocationLoading value)? saveTrainerLocationLoading,
    TResult Function(TrainerLocationSuccess value)? saveTrainerLocationSuccess,
    TResult Function(TrainerLocationError value)? saveTrainerLocationError,
    TResult Function(LocationPermissionError value)? locationPermissionError,
    required TResult orElse(),
  }) {
    if (locationPermissionError != null) {
      return locationPermissionError(this);
    }
    return orElse();
  }
}

abstract class LocationPermissionError implements LocationMapState {
  const factory LocationPermissionError(final String message) =
      _$LocationPermissionErrorImpl;

  String get message;

  /// Create a copy of LocationMapState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationPermissionErrorImplCopyWith<_$LocationPermissionErrorImpl>
      get copyWith => throw _privateConstructorUsedError;
}
