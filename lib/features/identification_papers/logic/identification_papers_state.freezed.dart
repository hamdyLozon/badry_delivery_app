// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'identification_papers_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$IdentificationPapersState<T> {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() uploadUserDataLoading,
    required TResult Function(AuthResponse authResponse) uploadUserDataSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) uploadUserDataError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? uploadUserDataLoading,
    TResult? Function(AuthResponse authResponse)? uploadUserDataSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? uploadUserDataError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? uploadUserDataLoading,
    TResult Function(AuthResponse authResponse)? uploadUserDataSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? uploadUserDataError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(UserDataUploadingLoading<T> value)
        uploadUserDataLoading,
    required TResult Function(UserDataUploadingSuccess<T> value)
        uploadUserDataSuccess,
    required TResult Function(UserDataUploadingError<T> value)
        uploadUserDataError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(UserDataUploadingLoading<T> value)? uploadUserDataLoading,
    TResult? Function(UserDataUploadingSuccess<T> value)? uploadUserDataSuccess,
    TResult? Function(UserDataUploadingError<T> value)? uploadUserDataError,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(UserDataUploadingLoading<T> value)? uploadUserDataLoading,
    TResult Function(UserDataUploadingSuccess<T> value)? uploadUserDataSuccess,
    TResult Function(UserDataUploadingError<T> value)? uploadUserDataError,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IdentificationPapersStateCopyWith<T, $Res> {
  factory $IdentificationPapersStateCopyWith(IdentificationPapersState<T> value,
          $Res Function(IdentificationPapersState<T>) then) =
      _$IdentificationPapersStateCopyWithImpl<T, $Res,
          IdentificationPapersState<T>>;
}

/// @nodoc
class _$IdentificationPapersStateCopyWithImpl<T, $Res,
        $Val extends IdentificationPapersState<T>>
    implements $IdentificationPapersStateCopyWith<T, $Res> {
  _$IdentificationPapersStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IdentificationPapersState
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
    extends _$IdentificationPapersStateCopyWithImpl<T, $Res, _$InitialImpl<T>>
    implements _$$InitialImplCopyWith<T, $Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl<T> _value, $Res Function(_$InitialImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of IdentificationPapersState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl<T> implements Initial<T> {
  const _$InitialImpl();

  @override
  String toString() {
    return 'IdentificationPapersState<$T>.initial()';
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
    required TResult Function() uploadUserDataLoading,
    required TResult Function(AuthResponse authResponse) uploadUserDataSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) uploadUserDataError,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? uploadUserDataLoading,
    TResult? Function(AuthResponse authResponse)? uploadUserDataSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? uploadUserDataError,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? uploadUserDataLoading,
    TResult Function(AuthResponse authResponse)? uploadUserDataSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? uploadUserDataError,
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
    required TResult Function(UserDataUploadingLoading<T> value)
        uploadUserDataLoading,
    required TResult Function(UserDataUploadingSuccess<T> value)
        uploadUserDataSuccess,
    required TResult Function(UserDataUploadingError<T> value)
        uploadUserDataError,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(UserDataUploadingLoading<T> value)? uploadUserDataLoading,
    TResult? Function(UserDataUploadingSuccess<T> value)? uploadUserDataSuccess,
    TResult? Function(UserDataUploadingError<T> value)? uploadUserDataError,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(UserDataUploadingLoading<T> value)? uploadUserDataLoading,
    TResult Function(UserDataUploadingSuccess<T> value)? uploadUserDataSuccess,
    TResult Function(UserDataUploadingError<T> value)? uploadUserDataError,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class Initial<T> implements IdentificationPapersState<T> {
  const factory Initial() = _$InitialImpl<T>;
}

/// @nodoc
abstract class _$$UserDataUploadingLoadingImplCopyWith<T, $Res> {
  factory _$$UserDataUploadingLoadingImplCopyWith(
          _$UserDataUploadingLoadingImpl<T> value,
          $Res Function(_$UserDataUploadingLoadingImpl<T>) then) =
      __$$UserDataUploadingLoadingImplCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$UserDataUploadingLoadingImplCopyWithImpl<T, $Res>
    extends _$IdentificationPapersStateCopyWithImpl<T, $Res,
        _$UserDataUploadingLoadingImpl<T>>
    implements _$$UserDataUploadingLoadingImplCopyWith<T, $Res> {
  __$$UserDataUploadingLoadingImplCopyWithImpl(
      _$UserDataUploadingLoadingImpl<T> _value,
      $Res Function(_$UserDataUploadingLoadingImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of IdentificationPapersState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UserDataUploadingLoadingImpl<T> implements UserDataUploadingLoading<T> {
  const _$UserDataUploadingLoadingImpl();

  @override
  String toString() {
    return 'IdentificationPapersState<$T>.uploadUserDataLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserDataUploadingLoadingImpl<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() uploadUserDataLoading,
    required TResult Function(AuthResponse authResponse) uploadUserDataSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) uploadUserDataError,
  }) {
    return uploadUserDataLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? uploadUserDataLoading,
    TResult? Function(AuthResponse authResponse)? uploadUserDataSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? uploadUserDataError,
  }) {
    return uploadUserDataLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? uploadUserDataLoading,
    TResult Function(AuthResponse authResponse)? uploadUserDataSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? uploadUserDataError,
    required TResult orElse(),
  }) {
    if (uploadUserDataLoading != null) {
      return uploadUserDataLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(UserDataUploadingLoading<T> value)
        uploadUserDataLoading,
    required TResult Function(UserDataUploadingSuccess<T> value)
        uploadUserDataSuccess,
    required TResult Function(UserDataUploadingError<T> value)
        uploadUserDataError,
  }) {
    return uploadUserDataLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(UserDataUploadingLoading<T> value)? uploadUserDataLoading,
    TResult? Function(UserDataUploadingSuccess<T> value)? uploadUserDataSuccess,
    TResult? Function(UserDataUploadingError<T> value)? uploadUserDataError,
  }) {
    return uploadUserDataLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(UserDataUploadingLoading<T> value)? uploadUserDataLoading,
    TResult Function(UserDataUploadingSuccess<T> value)? uploadUserDataSuccess,
    TResult Function(UserDataUploadingError<T> value)? uploadUserDataError,
    required TResult orElse(),
  }) {
    if (uploadUserDataLoading != null) {
      return uploadUserDataLoading(this);
    }
    return orElse();
  }
}

abstract class UserDataUploadingLoading<T>
    implements IdentificationPapersState<T> {
  const factory UserDataUploadingLoading() = _$UserDataUploadingLoadingImpl<T>;
}

/// @nodoc
abstract class _$$UserDataUploadingSuccessImplCopyWith<T, $Res> {
  factory _$$UserDataUploadingSuccessImplCopyWith(
          _$UserDataUploadingSuccessImpl<T> value,
          $Res Function(_$UserDataUploadingSuccessImpl<T>) then) =
      __$$UserDataUploadingSuccessImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({AuthResponse authResponse});
}

/// @nodoc
class __$$UserDataUploadingSuccessImplCopyWithImpl<T, $Res>
    extends _$IdentificationPapersStateCopyWithImpl<T, $Res,
        _$UserDataUploadingSuccessImpl<T>>
    implements _$$UserDataUploadingSuccessImplCopyWith<T, $Res> {
  __$$UserDataUploadingSuccessImplCopyWithImpl(
      _$UserDataUploadingSuccessImpl<T> _value,
      $Res Function(_$UserDataUploadingSuccessImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of IdentificationPapersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? authResponse = null,
  }) {
    return _then(_$UserDataUploadingSuccessImpl<T>(
      null == authResponse
          ? _value.authResponse
          : authResponse // ignore: cast_nullable_to_non_nullable
              as AuthResponse,
    ));
  }
}

/// @nodoc

class _$UserDataUploadingSuccessImpl<T> implements UserDataUploadingSuccess<T> {
  const _$UserDataUploadingSuccessImpl(this.authResponse);

  @override
  final AuthResponse authResponse;

  @override
  String toString() {
    return 'IdentificationPapersState<$T>.uploadUserDataSuccess(authResponse: $authResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserDataUploadingSuccessImpl<T> &&
            (identical(other.authResponse, authResponse) ||
                other.authResponse == authResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, authResponse);

  /// Create a copy of IdentificationPapersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserDataUploadingSuccessImplCopyWith<T, _$UserDataUploadingSuccessImpl<T>>
      get copyWith => __$$UserDataUploadingSuccessImplCopyWithImpl<T,
          _$UserDataUploadingSuccessImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() uploadUserDataLoading,
    required TResult Function(AuthResponse authResponse) uploadUserDataSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) uploadUserDataError,
  }) {
    return uploadUserDataSuccess(authResponse);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? uploadUserDataLoading,
    TResult? Function(AuthResponse authResponse)? uploadUserDataSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? uploadUserDataError,
  }) {
    return uploadUserDataSuccess?.call(authResponse);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? uploadUserDataLoading,
    TResult Function(AuthResponse authResponse)? uploadUserDataSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? uploadUserDataError,
    required TResult orElse(),
  }) {
    if (uploadUserDataSuccess != null) {
      return uploadUserDataSuccess(authResponse);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(UserDataUploadingLoading<T> value)
        uploadUserDataLoading,
    required TResult Function(UserDataUploadingSuccess<T> value)
        uploadUserDataSuccess,
    required TResult Function(UserDataUploadingError<T> value)
        uploadUserDataError,
  }) {
    return uploadUserDataSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(UserDataUploadingLoading<T> value)? uploadUserDataLoading,
    TResult? Function(UserDataUploadingSuccess<T> value)? uploadUserDataSuccess,
    TResult? Function(UserDataUploadingError<T> value)? uploadUserDataError,
  }) {
    return uploadUserDataSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(UserDataUploadingLoading<T> value)? uploadUserDataLoading,
    TResult Function(UserDataUploadingSuccess<T> value)? uploadUserDataSuccess,
    TResult Function(UserDataUploadingError<T> value)? uploadUserDataError,
    required TResult orElse(),
  }) {
    if (uploadUserDataSuccess != null) {
      return uploadUserDataSuccess(this);
    }
    return orElse();
  }
}

abstract class UserDataUploadingSuccess<T>
    implements IdentificationPapersState<T> {
  const factory UserDataUploadingSuccess(final AuthResponse authResponse) =
      _$UserDataUploadingSuccessImpl<T>;

  AuthResponse get authResponse;

  /// Create a copy of IdentificationPapersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserDataUploadingSuccessImplCopyWith<T, _$UserDataUploadingSuccessImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UserDataUploadingErrorImplCopyWith<T, $Res> {
  factory _$$UserDataUploadingErrorImplCopyWith(
          _$UserDataUploadingErrorImpl<T> value,
          $Res Function(_$UserDataUploadingErrorImpl<T>) then) =
      __$$UserDataUploadingErrorImplCopyWithImpl<T, $Res>;
  @useResult
  $Res call({ApiErrorModel apiErrorModel});
}

/// @nodoc
class __$$UserDataUploadingErrorImplCopyWithImpl<T, $Res>
    extends _$IdentificationPapersStateCopyWithImpl<T, $Res,
        _$UserDataUploadingErrorImpl<T>>
    implements _$$UserDataUploadingErrorImplCopyWith<T, $Res> {
  __$$UserDataUploadingErrorImplCopyWithImpl(
      _$UserDataUploadingErrorImpl<T> _value,
      $Res Function(_$UserDataUploadingErrorImpl<T>) _then)
      : super(_value, _then);

  /// Create a copy of IdentificationPapersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? apiErrorModel = null,
  }) {
    return _then(_$UserDataUploadingErrorImpl<T>(
      null == apiErrorModel
          ? _value.apiErrorModel
          : apiErrorModel // ignore: cast_nullable_to_non_nullable
              as ApiErrorModel,
    ));
  }
}

/// @nodoc

class _$UserDataUploadingErrorImpl<T> implements UserDataUploadingError<T> {
  const _$UserDataUploadingErrorImpl(this.apiErrorModel);

  @override
  final ApiErrorModel apiErrorModel;

  @override
  String toString() {
    return 'IdentificationPapersState<$T>.uploadUserDataError(apiErrorModel: $apiErrorModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserDataUploadingErrorImpl<T> &&
            (identical(other.apiErrorModel, apiErrorModel) ||
                other.apiErrorModel == apiErrorModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, apiErrorModel);

  /// Create a copy of IdentificationPapersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserDataUploadingErrorImplCopyWith<T, _$UserDataUploadingErrorImpl<T>>
      get copyWith => __$$UserDataUploadingErrorImplCopyWithImpl<T,
          _$UserDataUploadingErrorImpl<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() uploadUserDataLoading,
    required TResult Function(AuthResponse authResponse) uploadUserDataSuccess,
    required TResult Function(ApiErrorModel apiErrorModel) uploadUserDataError,
  }) {
    return uploadUserDataError(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? uploadUserDataLoading,
    TResult? Function(AuthResponse authResponse)? uploadUserDataSuccess,
    TResult? Function(ApiErrorModel apiErrorModel)? uploadUserDataError,
  }) {
    return uploadUserDataError?.call(apiErrorModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? uploadUserDataLoading,
    TResult Function(AuthResponse authResponse)? uploadUserDataSuccess,
    TResult Function(ApiErrorModel apiErrorModel)? uploadUserDataError,
    required TResult orElse(),
  }) {
    if (uploadUserDataError != null) {
      return uploadUserDataError(apiErrorModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initial<T> value) initial,
    required TResult Function(UserDataUploadingLoading<T> value)
        uploadUserDataLoading,
    required TResult Function(UserDataUploadingSuccess<T> value)
        uploadUserDataSuccess,
    required TResult Function(UserDataUploadingError<T> value)
        uploadUserDataError,
  }) {
    return uploadUserDataError(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initial<T> value)? initial,
    TResult? Function(UserDataUploadingLoading<T> value)? uploadUserDataLoading,
    TResult? Function(UserDataUploadingSuccess<T> value)? uploadUserDataSuccess,
    TResult? Function(UserDataUploadingError<T> value)? uploadUserDataError,
  }) {
    return uploadUserDataError?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initial<T> value)? initial,
    TResult Function(UserDataUploadingLoading<T> value)? uploadUserDataLoading,
    TResult Function(UserDataUploadingSuccess<T> value)? uploadUserDataSuccess,
    TResult Function(UserDataUploadingError<T> value)? uploadUserDataError,
    required TResult orElse(),
  }) {
    if (uploadUserDataError != null) {
      return uploadUserDataError(this);
    }
    return orElse();
  }
}

abstract class UserDataUploadingError<T>
    implements IdentificationPapersState<T> {
  const factory UserDataUploadingError(final ApiErrorModel apiErrorModel) =
      _$UserDataUploadingErrorImpl<T>;

  ApiErrorModel get apiErrorModel;

  /// Create a copy of IdentificationPapersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserDataUploadingErrorImplCopyWith<T, _$UserDataUploadingErrorImpl<T>>
      get copyWith => throw _privateConstructorUsedError;
}
