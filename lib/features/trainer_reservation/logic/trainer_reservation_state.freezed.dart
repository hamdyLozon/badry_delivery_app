// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trainer_reservation_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TrainerReservationState<T> {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getTrainerReservationsLoading,
    required TResult Function(ReservationsResponse trainerReservationResponse)
        getTrainerReservationsSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        getTrainerReservationsError,
    required TResult Function() cancelReservationLoading,
    required TResult Function(ReservationResponse reservationsResponse)
        cancelReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        cancelReservationError,
    required TResult Function() finishReservationLoading,
    required TResult Function(BaseResponse reservationsResponse)
        finishReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        finishReservationError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getTrainerReservationsLoading,
    TResult? Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult? Function()? cancelReservationLoading,
    TResult? Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult? Function()? finishReservationLoading,
    TResult? Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? finishReservationError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getTrainerReservationsLoading,
    TResult Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult Function()? cancelReservationLoading,
    TResult Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult Function()? finishReservationLoading,
    TResult Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? finishReservationError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(TrainerReservationsLoading<T> value)
        getTrainerReservationsLoading,
    required TResult Function(TrainerReservationsSuccess<T> value)
        getTrainerReservationsSuccess,
    required TResult Function(TrainerReservationsError<T> value)
        getTrainerReservationsError,
    required TResult Function(ReservationCancelLoading<T> value)
        cancelReservationLoading,
    required TResult Function(ReservationCancelSuccess<T> value)
        cancelReservationSuccess,
    required TResult Function(ReservationCancelError<T> value)
        cancelReservationError,
    required TResult Function(ReservationFinishLoading<T> value)
        finishReservationLoading,
    required TResult Function(ReservationFinishSuccess<T> value)
        finishReservationSuccess,
    required TResult Function(ReservationFinishError<T> value)
        finishReservationError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult? Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult? Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult? Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult? Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult? Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult? Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult? Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult? Function(ReservationFinishError<T> value)? finishReservationError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult Function(ReservationFinishError<T> value)? finishReservationError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrainerReservationStateCopyWith<T, $Res> {
  factory $TrainerReservationStateCopyWith(TrainerReservationState<T> value,
          $Res Function(TrainerReservationState<T>) then) =
      _$TrainerReservationStateCopyWithImpl<T, $Res,
          TrainerReservationState<T>>;
}

/// @nodoc
class _$TrainerReservationStateCopyWithImpl<T, $Res,
        $Val extends TrainerReservationState<T>>
    implements $TrainerReservationStateCopyWith<T, $Res> {
  _$TrainerReservationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrainerReservationState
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
    extends _$TrainerReservationStateCopyWithImpl<T, $Res, _$InitialImpl<T>>
    implements _$$InitialImplCopyWith<T, $Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl<T> _value, $Res Function(_$InitialImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl<T> implements Initial<T> {
  const _$InitialImpl();

  @override
  String toString() {
    return 'TrainerReservationState<$T>.initial()';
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
    required TResult Function() getTrainerReservationsLoading,
    required TResult Function(ReservationsResponse trainerReservationResponse)
        getTrainerReservationsSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        getTrainerReservationsError,
    required TResult Function() cancelReservationLoading,
    required TResult Function(ReservationResponse reservationsResponse)
        cancelReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        cancelReservationError,
    required TResult Function() finishReservationLoading,
    required TResult Function(BaseResponse reservationsResponse)
        finishReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        finishReservationError,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getTrainerReservationsLoading,
    TResult? Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult? Function()? cancelReservationLoading,
    TResult? Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult? Function()? finishReservationLoading,
    TResult? Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? finishReservationError,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getTrainerReservationsLoading,
    TResult Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult Function()? cancelReservationLoading,
    TResult Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult Function()? finishReservationLoading,
    TResult Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? finishReservationError,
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
    required TResult Function(TrainerReservationsLoading<T> value)
        getTrainerReservationsLoading,
    required TResult Function(TrainerReservationsSuccess<T> value)
        getTrainerReservationsSuccess,
    required TResult Function(TrainerReservationsError<T> value)
        getTrainerReservationsError,
    required TResult Function(ReservationCancelLoading<T> value)
        cancelReservationLoading,
    required TResult Function(ReservationCancelSuccess<T> value)
        cancelReservationSuccess,
    required TResult Function(ReservationCancelError<T> value)
        cancelReservationError,
    required TResult Function(ReservationFinishLoading<T> value)
        finishReservationLoading,
    required TResult Function(ReservationFinishSuccess<T> value)
        finishReservationSuccess,
    required TResult Function(ReservationFinishError<T> value)
        finishReservationError,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult? Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult? Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult? Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult? Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult? Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult? Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult? Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult? Function(ReservationFinishError<T> value)? finishReservationError,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult Function(ReservationFinishError<T> value)? finishReservationError,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class Initial<T> implements TrainerReservationState<T> {
  const factory Initial() = _$InitialImpl<T>;
}

/// @nodoc
abstract class _$$TrainerReservationsLoadingImplCopyWith<T, $Res> {
  factory _$$TrainerReservationsLoadingImplCopyWith(
          _$TrainerReservationsLoadingImpl<T> value,
          $Res Function(_$TrainerReservationsLoadingImpl<T>) then) =
      __$$TrainerReservationsLoadingImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$TrainerReservationsLoadingImplCopyWithImpl<T, $Res>
    extends _$TrainerReservationStateCopyWithImpl<T, $Res,
        _$TrainerReservationsLoadingImpl<T>>
    implements _$$TrainerReservationsLoadingImplCopyWith<T, $Res> {
  __$$TrainerReservationsLoadingImplCopyWithImpl(
      _$TrainerReservationsLoadingImpl<T> _value,
      $Res Function(_$TrainerReservationsLoadingImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$TrainerReservationsLoadingImpl<T>
    implements TrainerReservationsLoading<T> {
  const _$TrainerReservationsLoadingImpl();

  @override
  String toString() {
    return 'TrainerReservationState<$T>.getTrainerReservationsLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainerReservationsLoadingImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getTrainerReservationsLoading,
    required TResult Function(ReservationsResponse trainerReservationResponse)
        getTrainerReservationsSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        getTrainerReservationsError,
    required TResult Function() cancelReservationLoading,
    required TResult Function(ReservationResponse reservationsResponse)
        cancelReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        cancelReservationError,
    required TResult Function() finishReservationLoading,
    required TResult Function(BaseResponse reservationsResponse)
        finishReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        finishReservationError,
  }) {
    return getTrainerReservationsLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getTrainerReservationsLoading,
    TResult? Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult? Function()? cancelReservationLoading,
    TResult? Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult? Function()? finishReservationLoading,
    TResult? Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? finishReservationError,
  }) {
    return getTrainerReservationsLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getTrainerReservationsLoading,
    TResult Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult Function()? cancelReservationLoading,
    TResult Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult Function()? finishReservationLoading,
    TResult Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? finishReservationError,
    required TResult orElse(),
  }) {
    if (getTrainerReservationsLoading != null) {
      return getTrainerReservationsLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(TrainerReservationsLoading<T> value)
        getTrainerReservationsLoading,
    required TResult Function(TrainerReservationsSuccess<T> value)
        getTrainerReservationsSuccess,
    required TResult Function(TrainerReservationsError<T> value)
        getTrainerReservationsError,
    required TResult Function(ReservationCancelLoading<T> value)
        cancelReservationLoading,
    required TResult Function(ReservationCancelSuccess<T> value)
        cancelReservationSuccess,
    required TResult Function(ReservationCancelError<T> value)
        cancelReservationError,
    required TResult Function(ReservationFinishLoading<T> value)
        finishReservationLoading,
    required TResult Function(ReservationFinishSuccess<T> value)
        finishReservationSuccess,
    required TResult Function(ReservationFinishError<T> value)
        finishReservationError,
  }) {
    return getTrainerReservationsLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult? Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult? Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult? Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult? Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult? Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult? Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult? Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult? Function(ReservationFinishError<T> value)? finishReservationError,
  }) {
    return getTrainerReservationsLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult Function(ReservationFinishError<T> value)? finishReservationError,
    required TResult orElse(),
  }) {
    if (getTrainerReservationsLoading != null) {
      return getTrainerReservationsLoading(this);
    }
    return orElse();
  }
}

abstract class TrainerReservationsLoading<T>
    implements TrainerReservationState<T> {
  const factory TrainerReservationsLoading() =
      _$TrainerReservationsLoadingImpl<T>;
}

/// @nodoc
abstract class _$$TrainerReservationsSuccessImplCopyWith<T, $Res> {
  factory _$$TrainerReservationsSuccessImplCopyWith(
          _$TrainerReservationsSuccessImpl<T> value,
          $Res Function(_$TrainerReservationsSuccessImpl<T>) then) =
      __$$TrainerReservationsSuccessImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({ReservationsResponse trainerReservationResponse});
}

/// @nodoc
class __$$TrainerReservationsSuccessImplCopyWithImpl<T, $Res>
    extends _$TrainerReservationStateCopyWithImpl<T, $Res,
        _$TrainerReservationsSuccessImpl<T>>
    implements _$$TrainerReservationsSuccessImplCopyWith<T, $Res> {
  __$$TrainerReservationsSuccessImplCopyWithImpl(
      _$TrainerReservationsSuccessImpl<T> _value,
      $Res Function(_$TrainerReservationsSuccessImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? trainerReservationResponse = null,
  }) {
    return _then(_$TrainerReservationsSuccessImpl<T>(
      null == trainerReservationResponse
          ? _value.trainerReservationResponse
          : trainerReservationResponse // ignore: cast_nullable_to_non_nullable
              as ReservationsResponse,
    ));
  }
}

/// @nodoc

class _$TrainerReservationsSuccessImpl<T>
    implements TrainerReservationsSuccess<T> {
  const _$TrainerReservationsSuccessImpl(this.trainerReservationResponse);

  @override
  final ReservationsResponse trainerReservationResponse;

  @override
  String toString() {
    return 'TrainerReservationState<$T>.getTrainerReservationsSuccess(trainerReservationResponse: $trainerReservationResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainerReservationsSuccessImpl<T> &&
            (identical(other.trainerReservationResponse,
                    trainerReservationResponse) ||
                other.trainerReservationResponse ==
                    trainerReservationResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, trainerReservationResponse);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrainerReservationsSuccessImplCopyWith<T,
          _$TrainerReservationsSuccessImpl<T>>
      get copyWith => __$$TrainerReservationsSuccessImplCopyWithImpl<T,
          _$TrainerReservationsSuccessImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getTrainerReservationsLoading,
    required TResult Function(ReservationsResponse trainerReservationResponse)
        getTrainerReservationsSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        getTrainerReservationsError,
    required TResult Function() cancelReservationLoading,
    required TResult Function(ReservationResponse reservationsResponse)
        cancelReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        cancelReservationError,
    required TResult Function() finishReservationLoading,
    required TResult Function(BaseResponse reservationsResponse)
        finishReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        finishReservationError,
  }) {
    return getTrainerReservationsSuccess(trainerReservationResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getTrainerReservationsLoading,
    TResult? Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult? Function()? cancelReservationLoading,
    TResult? Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult? Function()? finishReservationLoading,
    TResult? Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? finishReservationError,
  }) {
    return getTrainerReservationsSuccess?.call(trainerReservationResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getTrainerReservationsLoading,
    TResult Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult Function()? cancelReservationLoading,
    TResult Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult Function()? finishReservationLoading,
    TResult Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? finishReservationError,
    required TResult orElse(),
  }) {
    if (getTrainerReservationsSuccess != null) {
      return getTrainerReservationsSuccess(trainerReservationResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(TrainerReservationsLoading<T> value)
        getTrainerReservationsLoading,
    required TResult Function(TrainerReservationsSuccess<T> value)
        getTrainerReservationsSuccess,
    required TResult Function(TrainerReservationsError<T> value)
        getTrainerReservationsError,
    required TResult Function(ReservationCancelLoading<T> value)
        cancelReservationLoading,
    required TResult Function(ReservationCancelSuccess<T> value)
        cancelReservationSuccess,
    required TResult Function(ReservationCancelError<T> value)
        cancelReservationError,
    required TResult Function(ReservationFinishLoading<T> value)
        finishReservationLoading,
    required TResult Function(ReservationFinishSuccess<T> value)
        finishReservationSuccess,
    required TResult Function(ReservationFinishError<T> value)
        finishReservationError,
  }) {
    return getTrainerReservationsSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult? Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult? Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult? Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult? Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult? Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult? Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult? Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult? Function(ReservationFinishError<T> value)? finishReservationError,
  }) {
    return getTrainerReservationsSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult Function(ReservationFinishError<T> value)? finishReservationError,
    required TResult orElse(),
  }) {
    if (getTrainerReservationsSuccess != null) {
      return getTrainerReservationsSuccess(this);
    }
    return orElse();
  }
}

abstract class TrainerReservationsSuccess<T>
    implements TrainerReservationState<T> {
  const factory TrainerReservationsSuccess(
          final ReservationsResponse trainerReservationResponse) =
      _$TrainerReservationsSuccessImpl<T>;

  ReservationsResponse get trainerReservationResponse;

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrainerReservationsSuccessImplCopyWith<T,
          _$TrainerReservationsSuccessImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TrainerReservationsErrorImplCopyWith<T, $Res> {
  factory _$$TrainerReservationsErrorImplCopyWith(
          _$TrainerReservationsErrorImpl<T> value,
          $Res Function(_$TrainerReservationsErrorImpl<T>) then) =
      __$$TrainerReservationsErrorImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({ApiErrorModel apiErrorModel});
}

/// @nodoc
class __$$TrainerReservationsErrorImplCopyWithImpl<T, $Res>
    extends _$TrainerReservationStateCopyWithImpl<T, $Res,
        _$TrainerReservationsErrorImpl<T>>
    implements _$$TrainerReservationsErrorImplCopyWith<T, $Res> {
  __$$TrainerReservationsErrorImplCopyWithImpl(
      _$TrainerReservationsErrorImpl<T> _value,
      $Res Function(_$TrainerReservationsErrorImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiErrorModel = null,
  }) {
    return _then(_$TrainerReservationsErrorImpl<T>(
      null == apiErrorModel
          ? _value.apiErrorModel
          : apiErrorModel // ignore: cast_nullable_to_non_nullable
              as ApiErrorModel,
    ));
  }
}

/// @nodoc

class _$TrainerReservationsErrorImpl<T> implements TrainerReservationsError<T> {
  const _$TrainerReservationsErrorImpl(this.apiErrorModel);

  @override
  final ApiErrorModel apiErrorModel;

  @override
  String toString() {
    return 'TrainerReservationState<$T>.getTrainerReservationsError(apiErrorModel: $apiErrorModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainerReservationsErrorImpl<T> &&
            (identical(other.apiErrorModel, apiErrorModel) ||
                other.apiErrorModel == apiErrorModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, apiErrorModel);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrainerReservationsErrorImplCopyWith<T, _$TrainerReservationsErrorImpl<T>>
      get copyWith => __$$TrainerReservationsErrorImplCopyWithImpl<T,
          _$TrainerReservationsErrorImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getTrainerReservationsLoading,
    required TResult Function(ReservationsResponse trainerReservationResponse)
        getTrainerReservationsSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        getTrainerReservationsError,
    required TResult Function() cancelReservationLoading,
    required TResult Function(ReservationResponse reservationsResponse)
        cancelReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        cancelReservationError,
    required TResult Function() finishReservationLoading,
    required TResult Function(BaseResponse reservationsResponse)
        finishReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        finishReservationError,
  }) {
    return getTrainerReservationsError(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getTrainerReservationsLoading,
    TResult? Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult? Function()? cancelReservationLoading,
    TResult? Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult? Function()? finishReservationLoading,
    TResult? Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? finishReservationError,
  }) {
    return getTrainerReservationsError?.call(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getTrainerReservationsLoading,
    TResult Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult Function()? cancelReservationLoading,
    TResult Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult Function()? finishReservationLoading,
    TResult Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? finishReservationError,
    required TResult orElse(),
  }) {
    if (getTrainerReservationsError != null) {
      return getTrainerReservationsError(apiErrorModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(TrainerReservationsLoading<T> value)
        getTrainerReservationsLoading,
    required TResult Function(TrainerReservationsSuccess<T> value)
        getTrainerReservationsSuccess,
    required TResult Function(TrainerReservationsError<T> value)
        getTrainerReservationsError,
    required TResult Function(ReservationCancelLoading<T> value)
        cancelReservationLoading,
    required TResult Function(ReservationCancelSuccess<T> value)
        cancelReservationSuccess,
    required TResult Function(ReservationCancelError<T> value)
        cancelReservationError,
    required TResult Function(ReservationFinishLoading<T> value)
        finishReservationLoading,
    required TResult Function(ReservationFinishSuccess<T> value)
        finishReservationSuccess,
    required TResult Function(ReservationFinishError<T> value)
        finishReservationError,
  }) {
    return getTrainerReservationsError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult? Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult? Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult? Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult? Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult? Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult? Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult? Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult? Function(ReservationFinishError<T> value)? finishReservationError,
  }) {
    return getTrainerReservationsError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult Function(ReservationFinishError<T> value)? finishReservationError,
    required TResult orElse(),
  }) {
    if (getTrainerReservationsError != null) {
      return getTrainerReservationsError(this);
    }
    return orElse();
  }
}

abstract class TrainerReservationsError<T>
    implements TrainerReservationState<T> {
  const factory TrainerReservationsError(final ApiErrorModel apiErrorModel) =
      _$TrainerReservationsErrorImpl<T>;

  ApiErrorModel get apiErrorModel;

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrainerReservationsErrorImplCopyWith<T, _$TrainerReservationsErrorImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReservationCancelLoadingImplCopyWith<T, $Res> {
  factory _$$ReservationCancelLoadingImplCopyWith(
          _$ReservationCancelLoadingImpl<T> value,
          $Res Function(_$ReservationCancelLoadingImpl<T>) then) =
      __$$ReservationCancelLoadingImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$ReservationCancelLoadingImplCopyWithImpl<T, $Res>
    extends _$TrainerReservationStateCopyWithImpl<T, $Res,
        _$ReservationCancelLoadingImpl<T>>
    implements _$$ReservationCancelLoadingImplCopyWith<T, $Res> {
  __$$ReservationCancelLoadingImplCopyWithImpl(
      _$ReservationCancelLoadingImpl<T> _value,
      $Res Function(_$ReservationCancelLoadingImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ReservationCancelLoadingImpl<T> implements ReservationCancelLoading<T> {
  const _$ReservationCancelLoadingImpl();

  @override
  String toString() {
    return 'TrainerReservationState<$T>.cancelReservationLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationCancelLoadingImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getTrainerReservationsLoading,
    required TResult Function(ReservationsResponse trainerReservationResponse)
        getTrainerReservationsSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        getTrainerReservationsError,
    required TResult Function() cancelReservationLoading,
    required TResult Function(ReservationResponse reservationsResponse)
        cancelReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        cancelReservationError,
    required TResult Function() finishReservationLoading,
    required TResult Function(BaseResponse reservationsResponse)
        finishReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        finishReservationError,
  }) {
    return cancelReservationLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getTrainerReservationsLoading,
    TResult? Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult? Function()? cancelReservationLoading,
    TResult? Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult? Function()? finishReservationLoading,
    TResult? Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? finishReservationError,
  }) {
    return cancelReservationLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getTrainerReservationsLoading,
    TResult Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult Function()? cancelReservationLoading,
    TResult Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult Function()? finishReservationLoading,
    TResult Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? finishReservationError,
    required TResult orElse(),
  }) {
    if (cancelReservationLoading != null) {
      return cancelReservationLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(TrainerReservationsLoading<T> value)
        getTrainerReservationsLoading,
    required TResult Function(TrainerReservationsSuccess<T> value)
        getTrainerReservationsSuccess,
    required TResult Function(TrainerReservationsError<T> value)
        getTrainerReservationsError,
    required TResult Function(ReservationCancelLoading<T> value)
        cancelReservationLoading,
    required TResult Function(ReservationCancelSuccess<T> value)
        cancelReservationSuccess,
    required TResult Function(ReservationCancelError<T> value)
        cancelReservationError,
    required TResult Function(ReservationFinishLoading<T> value)
        finishReservationLoading,
    required TResult Function(ReservationFinishSuccess<T> value)
        finishReservationSuccess,
    required TResult Function(ReservationFinishError<T> value)
        finishReservationError,
  }) {
    return cancelReservationLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult? Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult? Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult? Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult? Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult? Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult? Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult? Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult? Function(ReservationFinishError<T> value)? finishReservationError,
  }) {
    return cancelReservationLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult Function(ReservationFinishError<T> value)? finishReservationError,
    required TResult orElse(),
  }) {
    if (cancelReservationLoading != null) {
      return cancelReservationLoading(this);
    }
    return orElse();
  }
}

abstract class ReservationCancelLoading<T>
    implements TrainerReservationState<T> {
  const factory ReservationCancelLoading() = _$ReservationCancelLoadingImpl<T>;
}

/// @nodoc
abstract class _$$ReservationCancelSuccessImplCopyWith<T, $Res> {
  factory _$$ReservationCancelSuccessImplCopyWith(
          _$ReservationCancelSuccessImpl<T> value,
          $Res Function(_$ReservationCancelSuccessImpl<T>) then) =
      __$$ReservationCancelSuccessImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({ReservationResponse reservationsResponse});
}

/// @nodoc
class __$$ReservationCancelSuccessImplCopyWithImpl<T, $Res>
    extends _$TrainerReservationStateCopyWithImpl<T, $Res,
        _$ReservationCancelSuccessImpl<T>>
    implements _$$ReservationCancelSuccessImplCopyWith<T, $Res> {
  __$$ReservationCancelSuccessImplCopyWithImpl(
      _$ReservationCancelSuccessImpl<T> _value,
      $Res Function(_$ReservationCancelSuccessImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reservationsResponse = null,
  }) {
    return _then(_$ReservationCancelSuccessImpl<T>(
      null == reservationsResponse
          ? _value.reservationsResponse
          : reservationsResponse // ignore: cast_nullable_to_non_nullable
              as ReservationResponse,
    ));
  }
}

/// @nodoc

class _$ReservationCancelSuccessImpl<T> implements ReservationCancelSuccess<T> {
  const _$ReservationCancelSuccessImpl(this.reservationsResponse);

  @override
  final ReservationResponse reservationsResponse;

  @override
  String toString() {
    return 'TrainerReservationState<$T>.cancelReservationSuccess(reservationsResponse: $reservationsResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationCancelSuccessImpl<T> &&
            (identical(other.reservationsResponse, reservationsResponse) ||
                other.reservationsResponse == reservationsResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reservationsResponse);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReservationCancelSuccessImplCopyWith<T, _$ReservationCancelSuccessImpl<T>>
      get copyWith => __$$ReservationCancelSuccessImplCopyWithImpl<T,
          _$ReservationCancelSuccessImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getTrainerReservationsLoading,
    required TResult Function(ReservationsResponse trainerReservationResponse)
        getTrainerReservationsSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        getTrainerReservationsError,
    required TResult Function() cancelReservationLoading,
    required TResult Function(ReservationResponse reservationsResponse)
        cancelReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        cancelReservationError,
    required TResult Function() finishReservationLoading,
    required TResult Function(BaseResponse reservationsResponse)
        finishReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        finishReservationError,
  }) {
    return cancelReservationSuccess(reservationsResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getTrainerReservationsLoading,
    TResult? Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult? Function()? cancelReservationLoading,
    TResult? Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult? Function()? finishReservationLoading,
    TResult? Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? finishReservationError,
  }) {
    return cancelReservationSuccess?.call(reservationsResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getTrainerReservationsLoading,
    TResult Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult Function()? cancelReservationLoading,
    TResult Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult Function()? finishReservationLoading,
    TResult Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? finishReservationError,
    required TResult orElse(),
  }) {
    if (cancelReservationSuccess != null) {
      return cancelReservationSuccess(reservationsResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(TrainerReservationsLoading<T> value)
        getTrainerReservationsLoading,
    required TResult Function(TrainerReservationsSuccess<T> value)
        getTrainerReservationsSuccess,
    required TResult Function(TrainerReservationsError<T> value)
        getTrainerReservationsError,
    required TResult Function(ReservationCancelLoading<T> value)
        cancelReservationLoading,
    required TResult Function(ReservationCancelSuccess<T> value)
        cancelReservationSuccess,
    required TResult Function(ReservationCancelError<T> value)
        cancelReservationError,
    required TResult Function(ReservationFinishLoading<T> value)
        finishReservationLoading,
    required TResult Function(ReservationFinishSuccess<T> value)
        finishReservationSuccess,
    required TResult Function(ReservationFinishError<T> value)
        finishReservationError,
  }) {
    return cancelReservationSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult? Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult? Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult? Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult? Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult? Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult? Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult? Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult? Function(ReservationFinishError<T> value)? finishReservationError,
  }) {
    return cancelReservationSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult Function(ReservationFinishError<T> value)? finishReservationError,
    required TResult orElse(),
  }) {
    if (cancelReservationSuccess != null) {
      return cancelReservationSuccess(this);
    }
    return orElse();
  }
}

abstract class ReservationCancelSuccess<T>
    implements TrainerReservationState<T> {
  const factory ReservationCancelSuccess(
          final ReservationResponse reservationsResponse) =
      _$ReservationCancelSuccessImpl<T>;

  ReservationResponse get reservationsResponse;

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReservationCancelSuccessImplCopyWith<T, _$ReservationCancelSuccessImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReservationCancelErrorImplCopyWith<T, $Res> {
  factory _$$ReservationCancelErrorImplCopyWith(
          _$ReservationCancelErrorImpl<T> value,
          $Res Function(_$ReservationCancelErrorImpl<T>) then) =
      __$$ReservationCancelErrorImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({ApiErrorModel apiErrorModel});
}

/// @nodoc
class __$$ReservationCancelErrorImplCopyWithImpl<T, $Res>
    extends _$TrainerReservationStateCopyWithImpl<T, $Res,
        _$ReservationCancelErrorImpl<T>>
    implements _$$ReservationCancelErrorImplCopyWith<T, $Res> {
  __$$ReservationCancelErrorImplCopyWithImpl(
      _$ReservationCancelErrorImpl<T> _value,
      $Res Function(_$ReservationCancelErrorImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiErrorModel = null,
  }) {
    return _then(_$ReservationCancelErrorImpl<T>(
      null == apiErrorModel
          ? _value.apiErrorModel
          : apiErrorModel // ignore: cast_nullable_to_non_nullable
              as ApiErrorModel,
    ));
  }
}

/// @nodoc

class _$ReservationCancelErrorImpl<T> implements ReservationCancelError<T> {
  const _$ReservationCancelErrorImpl(this.apiErrorModel);

  @override
  final ApiErrorModel apiErrorModel;

  @override
  String toString() {
    return 'TrainerReservationState<$T>.cancelReservationError(apiErrorModel: $apiErrorModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationCancelErrorImpl<T> &&
            (identical(other.apiErrorModel, apiErrorModel) ||
                other.apiErrorModel == apiErrorModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, apiErrorModel);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReservationCancelErrorImplCopyWith<T, _$ReservationCancelErrorImpl<T>>
      get copyWith => __$$ReservationCancelErrorImplCopyWithImpl<T,
          _$ReservationCancelErrorImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getTrainerReservationsLoading,
    required TResult Function(ReservationsResponse trainerReservationResponse)
        getTrainerReservationsSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        getTrainerReservationsError,
    required TResult Function() cancelReservationLoading,
    required TResult Function(ReservationResponse reservationsResponse)
        cancelReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        cancelReservationError,
    required TResult Function() finishReservationLoading,
    required TResult Function(BaseResponse reservationsResponse)
        finishReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        finishReservationError,
  }) {
    return cancelReservationError(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getTrainerReservationsLoading,
    TResult? Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult? Function()? cancelReservationLoading,
    TResult? Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult? Function()? finishReservationLoading,
    TResult? Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? finishReservationError,
  }) {
    return cancelReservationError?.call(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getTrainerReservationsLoading,
    TResult Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult Function()? cancelReservationLoading,
    TResult Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult Function()? finishReservationLoading,
    TResult Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? finishReservationError,
    required TResult orElse(),
  }) {
    if (cancelReservationError != null) {
      return cancelReservationError(apiErrorModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(TrainerReservationsLoading<T> value)
        getTrainerReservationsLoading,
    required TResult Function(TrainerReservationsSuccess<T> value)
        getTrainerReservationsSuccess,
    required TResult Function(TrainerReservationsError<T> value)
        getTrainerReservationsError,
    required TResult Function(ReservationCancelLoading<T> value)
        cancelReservationLoading,
    required TResult Function(ReservationCancelSuccess<T> value)
        cancelReservationSuccess,
    required TResult Function(ReservationCancelError<T> value)
        cancelReservationError,
    required TResult Function(ReservationFinishLoading<T> value)
        finishReservationLoading,
    required TResult Function(ReservationFinishSuccess<T> value)
        finishReservationSuccess,
    required TResult Function(ReservationFinishError<T> value)
        finishReservationError,
  }) {
    return cancelReservationError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult? Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult? Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult? Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult? Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult? Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult? Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult? Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult? Function(ReservationFinishError<T> value)? finishReservationError,
  }) {
    return cancelReservationError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult Function(ReservationFinishError<T> value)? finishReservationError,
    required TResult orElse(),
  }) {
    if (cancelReservationError != null) {
      return cancelReservationError(this);
    }
    return orElse();
  }
}

abstract class ReservationCancelError<T> implements TrainerReservationState<T> {
  const factory ReservationCancelError(final ApiErrorModel apiErrorModel) =
      _$ReservationCancelErrorImpl<T>;

  ApiErrorModel get apiErrorModel;

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReservationCancelErrorImplCopyWith<T, _$ReservationCancelErrorImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReservationFinishLoadingImplCopyWith<T, $Res> {
  factory _$$ReservationFinishLoadingImplCopyWith(
          _$ReservationFinishLoadingImpl<T> value,
          $Res Function(_$ReservationFinishLoadingImpl<T>) then) =
      __$$ReservationFinishLoadingImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$ReservationFinishLoadingImplCopyWithImpl<T, $Res>
    extends _$TrainerReservationStateCopyWithImpl<T, $Res,
        _$ReservationFinishLoadingImpl<T>>
    implements _$$ReservationFinishLoadingImplCopyWith<T, $Res> {
  __$$ReservationFinishLoadingImplCopyWithImpl(
      _$ReservationFinishLoadingImpl<T> _value,
      $Res Function(_$ReservationFinishLoadingImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ReservationFinishLoadingImpl<T> implements ReservationFinishLoading<T> {
  const _$ReservationFinishLoadingImpl();

  @override
  String toString() {
    return 'TrainerReservationState<$T>.finishReservationLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationFinishLoadingImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getTrainerReservationsLoading,
    required TResult Function(ReservationsResponse trainerReservationResponse)
        getTrainerReservationsSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        getTrainerReservationsError,
    required TResult Function() cancelReservationLoading,
    required TResult Function(ReservationResponse reservationsResponse)
        cancelReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        cancelReservationError,
    required TResult Function() finishReservationLoading,
    required TResult Function(BaseResponse reservationsResponse)
        finishReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        finishReservationError,
  }) {
    return finishReservationLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getTrainerReservationsLoading,
    TResult? Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult? Function()? cancelReservationLoading,
    TResult? Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult? Function()? finishReservationLoading,
    TResult? Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? finishReservationError,
  }) {
    return finishReservationLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getTrainerReservationsLoading,
    TResult Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult Function()? cancelReservationLoading,
    TResult Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult Function()? finishReservationLoading,
    TResult Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? finishReservationError,
    required TResult orElse(),
  }) {
    if (finishReservationLoading != null) {
      return finishReservationLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(TrainerReservationsLoading<T> value)
        getTrainerReservationsLoading,
    required TResult Function(TrainerReservationsSuccess<T> value)
        getTrainerReservationsSuccess,
    required TResult Function(TrainerReservationsError<T> value)
        getTrainerReservationsError,
    required TResult Function(ReservationCancelLoading<T> value)
        cancelReservationLoading,
    required TResult Function(ReservationCancelSuccess<T> value)
        cancelReservationSuccess,
    required TResult Function(ReservationCancelError<T> value)
        cancelReservationError,
    required TResult Function(ReservationFinishLoading<T> value)
        finishReservationLoading,
    required TResult Function(ReservationFinishSuccess<T> value)
        finishReservationSuccess,
    required TResult Function(ReservationFinishError<T> value)
        finishReservationError,
  }) {
    return finishReservationLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult? Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult? Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult? Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult? Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult? Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult? Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult? Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult? Function(ReservationFinishError<T> value)? finishReservationError,
  }) {
    return finishReservationLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult Function(ReservationFinishError<T> value)? finishReservationError,
    required TResult orElse(),
  }) {
    if (finishReservationLoading != null) {
      return finishReservationLoading(this);
    }
    return orElse();
  }
}

abstract class ReservationFinishLoading<T>
    implements TrainerReservationState<T> {
  const factory ReservationFinishLoading() = _$ReservationFinishLoadingImpl<T>;
}

/// @nodoc
abstract class _$$ReservationFinishSuccessImplCopyWith<T, $Res> {
  factory _$$ReservationFinishSuccessImplCopyWith(
          _$ReservationFinishSuccessImpl<T> value,
          $Res Function(_$ReservationFinishSuccessImpl<T>) then) =
      __$$ReservationFinishSuccessImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({BaseResponse reservationsResponse});
}

/// @nodoc
class __$$ReservationFinishSuccessImplCopyWithImpl<T, $Res>
    extends _$TrainerReservationStateCopyWithImpl<T, $Res,
        _$ReservationFinishSuccessImpl<T>>
    implements _$$ReservationFinishSuccessImplCopyWith<T, $Res> {
  __$$ReservationFinishSuccessImplCopyWithImpl(
      _$ReservationFinishSuccessImpl<T> _value,
      $Res Function(_$ReservationFinishSuccessImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reservationsResponse = null,
  }) {
    return _then(_$ReservationFinishSuccessImpl<T>(
      null == reservationsResponse
          ? _value.reservationsResponse
          : reservationsResponse // ignore: cast_nullable_to_non_nullable
              as BaseResponse,
    ));
  }
}

/// @nodoc

class _$ReservationFinishSuccessImpl<T> implements ReservationFinishSuccess<T> {
  const _$ReservationFinishSuccessImpl(this.reservationsResponse);

  @override
  final BaseResponse reservationsResponse;

  @override
  String toString() {
    return 'TrainerReservationState<$T>.finishReservationSuccess(reservationsResponse: $reservationsResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationFinishSuccessImpl<T> &&
            (identical(other.reservationsResponse, reservationsResponse) ||
                other.reservationsResponse == reservationsResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reservationsResponse);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReservationFinishSuccessImplCopyWith<T, _$ReservationFinishSuccessImpl<T>>
      get copyWith => __$$ReservationFinishSuccessImplCopyWithImpl<T,
          _$ReservationFinishSuccessImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getTrainerReservationsLoading,
    required TResult Function(ReservationsResponse trainerReservationResponse)
        getTrainerReservationsSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        getTrainerReservationsError,
    required TResult Function() cancelReservationLoading,
    required TResult Function(ReservationResponse reservationsResponse)
        cancelReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        cancelReservationError,
    required TResult Function() finishReservationLoading,
    required TResult Function(BaseResponse reservationsResponse)
        finishReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        finishReservationError,
  }) {
    return finishReservationSuccess(reservationsResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getTrainerReservationsLoading,
    TResult? Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult? Function()? cancelReservationLoading,
    TResult? Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult? Function()? finishReservationLoading,
    TResult? Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? finishReservationError,
  }) {
    return finishReservationSuccess?.call(reservationsResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getTrainerReservationsLoading,
    TResult Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult Function()? cancelReservationLoading,
    TResult Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult Function()? finishReservationLoading,
    TResult Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? finishReservationError,
    required TResult orElse(),
  }) {
    if (finishReservationSuccess != null) {
      return finishReservationSuccess(reservationsResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(TrainerReservationsLoading<T> value)
        getTrainerReservationsLoading,
    required TResult Function(TrainerReservationsSuccess<T> value)
        getTrainerReservationsSuccess,
    required TResult Function(TrainerReservationsError<T> value)
        getTrainerReservationsError,
    required TResult Function(ReservationCancelLoading<T> value)
        cancelReservationLoading,
    required TResult Function(ReservationCancelSuccess<T> value)
        cancelReservationSuccess,
    required TResult Function(ReservationCancelError<T> value)
        cancelReservationError,
    required TResult Function(ReservationFinishLoading<T> value)
        finishReservationLoading,
    required TResult Function(ReservationFinishSuccess<T> value)
        finishReservationSuccess,
    required TResult Function(ReservationFinishError<T> value)
        finishReservationError,
  }) {
    return finishReservationSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult? Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult? Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult? Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult? Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult? Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult? Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult? Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult? Function(ReservationFinishError<T> value)? finishReservationError,
  }) {
    return finishReservationSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult Function(ReservationFinishError<T> value)? finishReservationError,
    required TResult orElse(),
  }) {
    if (finishReservationSuccess != null) {
      return finishReservationSuccess(this);
    }
    return orElse();
  }
}

abstract class ReservationFinishSuccess<T>
    implements TrainerReservationState<T> {
  const factory ReservationFinishSuccess(
          final BaseResponse reservationsResponse) =
      _$ReservationFinishSuccessImpl<T>;

  BaseResponse get reservationsResponse;

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReservationFinishSuccessImplCopyWith<T, _$ReservationFinishSuccessImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReservationFinishErrorImplCopyWith<T, $Res> {
  factory _$$ReservationFinishErrorImplCopyWith(
          _$ReservationFinishErrorImpl<T> value,
          $Res Function(_$ReservationFinishErrorImpl<T>) then) =
      __$$ReservationFinishErrorImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({ApiErrorModel apiErrorModel});
}

/// @nodoc
class __$$ReservationFinishErrorImplCopyWithImpl<T, $Res>
    extends _$TrainerReservationStateCopyWithImpl<T, $Res,
        _$ReservationFinishErrorImpl<T>>
    implements _$$ReservationFinishErrorImplCopyWith<T, $Res> {
  __$$ReservationFinishErrorImplCopyWithImpl(
      _$ReservationFinishErrorImpl<T> _value,
      $Res Function(_$ReservationFinishErrorImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiErrorModel = null,
  }) {
    return _then(_$ReservationFinishErrorImpl<T>(
      null == apiErrorModel
          ? _value.apiErrorModel
          : apiErrorModel // ignore: cast_nullable_to_non_nullable
              as ApiErrorModel,
    ));
  }
}

/// @nodoc

class _$ReservationFinishErrorImpl<T> implements ReservationFinishError<T> {
  const _$ReservationFinishErrorImpl(this.apiErrorModel);

  @override
  final ApiErrorModel apiErrorModel;

  @override
  String toString() {
    return 'TrainerReservationState<$T>.finishReservationError(apiErrorModel: $apiErrorModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationFinishErrorImpl<T> &&
            (identical(other.apiErrorModel, apiErrorModel) ||
                other.apiErrorModel == apiErrorModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, apiErrorModel);

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReservationFinishErrorImplCopyWith<T, _$ReservationFinishErrorImpl<T>>
      get copyWith => __$$ReservationFinishErrorImplCopyWithImpl<T,
          _$ReservationFinishErrorImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() getTrainerReservationsLoading,
    required TResult Function(ReservationsResponse trainerReservationResponse)
        getTrainerReservationsSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        getTrainerReservationsError,
    required TResult Function() cancelReservationLoading,
    required TResult Function(ReservationResponse reservationsResponse)
        cancelReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        cancelReservationError,
    required TResult Function() finishReservationLoading,
    required TResult Function(BaseResponse reservationsResponse)
        finishReservationSuccess,
    required TResult Function(ApiErrorModel apiErrorModel)
        finishReservationError,
  }) {
    return finishReservationError(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? getTrainerReservationsLoading,
    TResult? Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult? Function()? cancelReservationLoading,
    TResult? Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult? Function()? finishReservationLoading,
    TResult? Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? finishReservationError,
  }) {
    return finishReservationError?.call(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? getTrainerReservationsLoading,
    TResult Function(ReservationsResponse trainerReservationResponse)?
        getTrainerReservationsSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? getTrainerReservationsError,
    TResult Function()? cancelReservationLoading,
    TResult Function(ReservationResponse reservationsResponse)?
        cancelReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? cancelReservationError,
    TResult Function()? finishReservationLoading,
    TResult Function(BaseResponse reservationsResponse)?
        finishReservationSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? finishReservationError,
    required TResult orElse(),
  }) {
    if (finishReservationError != null) {
      return finishReservationError(apiErrorModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(TrainerReservationsLoading<T> value)
        getTrainerReservationsLoading,
    required TResult Function(TrainerReservationsSuccess<T> value)
        getTrainerReservationsSuccess,
    required TResult Function(TrainerReservationsError<T> value)
        getTrainerReservationsError,
    required TResult Function(ReservationCancelLoading<T> value)
        cancelReservationLoading,
    required TResult Function(ReservationCancelSuccess<T> value)
        cancelReservationSuccess,
    required TResult Function(ReservationCancelError<T> value)
        cancelReservationError,
    required TResult Function(ReservationFinishLoading<T> value)
        finishReservationLoading,
    required TResult Function(ReservationFinishSuccess<T> value)
        finishReservationSuccess,
    required TResult Function(ReservationFinishError<T> value)
        finishReservationError,
  }) {
    return finishReservationError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult? Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult? Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult? Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult? Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult? Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult? Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult? Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult? Function(ReservationFinishError<T> value)? finishReservationError,
  }) {
    return finishReservationError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(TrainerReservationsLoading<T> value)?
        getTrainerReservationsLoading,
    TResult Function(TrainerReservationsSuccess<T> value)?
        getTrainerReservationsSuccess,
    TResult Function(TrainerReservationsError<T> value)?
        getTrainerReservationsError,
    TResult Function(ReservationCancelLoading<T> value)?
        cancelReservationLoading,
    TResult Function(ReservationCancelSuccess<T> value)?
        cancelReservationSuccess,
    TResult Function(ReservationCancelError<T> value)? cancelReservationError,
    TResult Function(ReservationFinishLoading<T> value)?
        finishReservationLoading,
    TResult Function(ReservationFinishSuccess<T> value)?
        finishReservationSuccess,
    TResult Function(ReservationFinishError<T> value)? finishReservationError,
    required TResult orElse(),
  }) {
    if (finishReservationError != null) {
      return finishReservationError(this);
    }
    return orElse();
  }
}

abstract class ReservationFinishError<T> implements TrainerReservationState<T> {
  const factory ReservationFinishError(final ApiErrorModel apiErrorModel) =
      _$ReservationFinishErrorImpl<T>;

  ApiErrorModel get apiErrorModel;

  /// Create a copy of TrainerReservationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReservationFinishErrorImplCopyWith<T, _$ReservationFinishErrorImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}
