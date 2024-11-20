// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_otp_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LoginOtpState {
  LoginOTPModel get loginOTPModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LoginOTPModel loginOTPModel) loading,
    required TResult Function(LoginOTPModel loginOTPModel) content,
    required TResult Function(LoginOTPModel loginOTPModel, String? message)
        success,
    required TResult Function(LoginOTPModel loginOTPModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LoginOTPModel loginOTPModel)? loading,
    TResult? Function(LoginOTPModel loginOTPModel)? content,
    TResult? Function(LoginOTPModel loginOTPModel, String? message)? success,
    TResult? Function(LoginOTPModel loginOTPModel, String message)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LoginOTPModel loginOTPModel)? loading,
    TResult Function(LoginOTPModel loginOTPModel)? content,
    TResult Function(LoginOTPModel loginOTPModel, String? message)? success,
    TResult Function(LoginOTPModel loginOTPModel, String message)? failed,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Content value) content,
    required TResult Function(_Success value) success,
    required TResult Function(_Failed value) failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Content value)? content,
    TResult? Function(_Success value)? success,
    TResult? Function(_Failed value)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Content value)? content,
    TResult Function(_Success value)? success,
    TResult Function(_Failed value)? failed,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LoginOtpStateCopyWith<LoginOtpState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginOtpStateCopyWith<$Res> {
  factory $LoginOtpStateCopyWith(
          LoginOtpState value, $Res Function(LoginOtpState) then) =
      _$LoginOtpStateCopyWithImpl<$Res, LoginOtpState>;
  @useResult
  $Res call({LoginOTPModel loginOTPModel});

  $LoginOTPModelCopyWith<$Res> get loginOTPModel;
}

/// @nodoc
class _$LoginOtpStateCopyWithImpl<$Res, $Val extends LoginOtpState>
    implements $LoginOtpStateCopyWith<$Res> {
  _$LoginOtpStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loginOTPModel = null,
  }) {
    return _then(_value.copyWith(
      loginOTPModel: null == loginOTPModel
          ? _value.loginOTPModel
          : loginOTPModel // ignore: cast_nullable_to_non_nullable
              as LoginOTPModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LoginOTPModelCopyWith<$Res> get loginOTPModel {
    return $LoginOTPModelCopyWith<$Res>(_value.loginOTPModel, (value) {
      return _then(_value.copyWith(loginOTPModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $LoginOtpStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({LoginOTPModel loginOTPModel});

  @override
  $LoginOTPModelCopyWith<$Res> get loginOTPModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$LoginOtpStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loginOTPModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == loginOTPModel
          ? _value.loginOTPModel
          : loginOTPModel // ignore: cast_nullable_to_non_nullable
              as LoginOTPModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.loginOTPModel);

  @override
  final LoginOTPModel loginOTPModel;

  @override
  String toString() {
    return 'LoginOtpState.loading(loginOTPModel: $loginOTPModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.loginOTPModel, loginOTPModel) ||
                other.loginOTPModel == loginOTPModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, loginOTPModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LoginOTPModel loginOTPModel) loading,
    required TResult Function(LoginOTPModel loginOTPModel) content,
    required TResult Function(LoginOTPModel loginOTPModel, String? message)
        success,
    required TResult Function(LoginOTPModel loginOTPModel, String message)
        failed,
  }) {
    return loading(loginOTPModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LoginOTPModel loginOTPModel)? loading,
    TResult? Function(LoginOTPModel loginOTPModel)? content,
    TResult? Function(LoginOTPModel loginOTPModel, String? message)? success,
    TResult? Function(LoginOTPModel loginOTPModel, String message)? failed,
  }) {
    return loading?.call(loginOTPModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LoginOTPModel loginOTPModel)? loading,
    TResult Function(LoginOTPModel loginOTPModel)? content,
    TResult Function(LoginOTPModel loginOTPModel, String? message)? success,
    TResult Function(LoginOTPModel loginOTPModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(loginOTPModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Content value) content,
    required TResult Function(_Success value) success,
    required TResult Function(_Failed value) failed,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Content value)? content,
    TResult? Function(_Success value)? success,
    TResult? Function(_Failed value)? failed,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Content value)? content,
    TResult Function(_Success value)? success,
    TResult Function(_Failed value)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements LoginOtpState {
  const factory _Loading(final LoginOTPModel loginOTPModel) = _$LoadingImpl;

  @override
  LoginOTPModel get loginOTPModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $LoginOtpStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({LoginOTPModel loginOTPModel});

  @override
  $LoginOTPModelCopyWith<$Res> get loginOTPModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$LoginOtpStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loginOTPModel = null,
  }) {
    return _then(_$ContentImpl(
      null == loginOTPModel
          ? _value.loginOTPModel
          : loginOTPModel // ignore: cast_nullable_to_non_nullable
              as LoginOTPModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.loginOTPModel);

  @override
  final LoginOTPModel loginOTPModel;

  @override
  String toString() {
    return 'LoginOtpState.content(loginOTPModel: $loginOTPModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.loginOTPModel, loginOTPModel) ||
                other.loginOTPModel == loginOTPModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, loginOTPModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LoginOTPModel loginOTPModel) loading,
    required TResult Function(LoginOTPModel loginOTPModel) content,
    required TResult Function(LoginOTPModel loginOTPModel, String? message)
        success,
    required TResult Function(LoginOTPModel loginOTPModel, String message)
        failed,
  }) {
    return content(loginOTPModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LoginOTPModel loginOTPModel)? loading,
    TResult? Function(LoginOTPModel loginOTPModel)? content,
    TResult? Function(LoginOTPModel loginOTPModel, String? message)? success,
    TResult? Function(LoginOTPModel loginOTPModel, String message)? failed,
  }) {
    return content?.call(loginOTPModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LoginOTPModel loginOTPModel)? loading,
    TResult Function(LoginOTPModel loginOTPModel)? content,
    TResult Function(LoginOTPModel loginOTPModel, String? message)? success,
    TResult Function(LoginOTPModel loginOTPModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(loginOTPModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Content value) content,
    required TResult Function(_Success value) success,
    required TResult Function(_Failed value) failed,
  }) {
    return content(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Content value)? content,
    TResult? Function(_Success value)? success,
    TResult? Function(_Failed value)? failed,
  }) {
    return content?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Content value)? content,
    TResult Function(_Success value)? success,
    TResult Function(_Failed value)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(this);
    }
    return orElse();
  }
}

abstract class _Content implements LoginOtpState {
  const factory _Content(final LoginOTPModel loginOTPModel) = _$ContentImpl;

  @override
  LoginOTPModel get loginOTPModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $LoginOtpStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({LoginOTPModel loginOTPModel, String? message});

  @override
  $LoginOTPModelCopyWith<$Res> get loginOTPModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$LoginOtpStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loginOTPModel = null,
    Object? message = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == loginOTPModel
          ? _value.loginOTPModel
          : loginOTPModel // ignore: cast_nullable_to_non_nullable
              as LoginOTPModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.loginOTPModel, this.message);

  @override
  final LoginOTPModel loginOTPModel;
  @override
  final String? message;

  @override
  String toString() {
    return 'LoginOtpState.success(loginOTPModel: $loginOTPModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.loginOTPModel, loginOTPModel) ||
                other.loginOTPModel == loginOTPModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, loginOTPModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LoginOTPModel loginOTPModel) loading,
    required TResult Function(LoginOTPModel loginOTPModel) content,
    required TResult Function(LoginOTPModel loginOTPModel, String? message)
        success,
    required TResult Function(LoginOTPModel loginOTPModel, String message)
        failed,
  }) {
    return success(loginOTPModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LoginOTPModel loginOTPModel)? loading,
    TResult? Function(LoginOTPModel loginOTPModel)? content,
    TResult? Function(LoginOTPModel loginOTPModel, String? message)? success,
    TResult? Function(LoginOTPModel loginOTPModel, String message)? failed,
  }) {
    return success?.call(loginOTPModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LoginOTPModel loginOTPModel)? loading,
    TResult Function(LoginOTPModel loginOTPModel)? content,
    TResult Function(LoginOTPModel loginOTPModel, String? message)? success,
    TResult Function(LoginOTPModel loginOTPModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(loginOTPModel, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Content value) content,
    required TResult Function(_Success value) success,
    required TResult Function(_Failed value) failed,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Content value)? content,
    TResult? Function(_Success value)? success,
    TResult? Function(_Failed value)? failed,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Content value)? content,
    TResult Function(_Success value)? success,
    TResult Function(_Failed value)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class _Success implements LoginOtpState {
  const factory _Success(
      final LoginOTPModel loginOTPModel, final String? message) = _$SuccessImpl;

  @override
  LoginOTPModel get loginOTPModel;
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $LoginOtpStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({LoginOTPModel loginOTPModel, String message});

  @override
  $LoginOTPModelCopyWith<$Res> get loginOTPModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$LoginOtpStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loginOTPModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == loginOTPModel
          ? _value.loginOTPModel
          : loginOTPModel // ignore: cast_nullable_to_non_nullable
              as LoginOTPModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.loginOTPModel, this.message);

  @override
  final LoginOTPModel loginOTPModel;
  @override
  final String message;

  @override
  String toString() {
    return 'LoginOtpState.failed(loginOTPModel: $loginOTPModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.loginOTPModel, loginOTPModel) ||
                other.loginOTPModel == loginOTPModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, loginOTPModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LoginOTPModel loginOTPModel) loading,
    required TResult Function(LoginOTPModel loginOTPModel) content,
    required TResult Function(LoginOTPModel loginOTPModel, String? message)
        success,
    required TResult Function(LoginOTPModel loginOTPModel, String message)
        failed,
  }) {
    return failed(loginOTPModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LoginOTPModel loginOTPModel)? loading,
    TResult? Function(LoginOTPModel loginOTPModel)? content,
    TResult? Function(LoginOTPModel loginOTPModel, String? message)? success,
    TResult? Function(LoginOTPModel loginOTPModel, String message)? failed,
  }) {
    return failed?.call(loginOTPModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LoginOTPModel loginOTPModel)? loading,
    TResult Function(LoginOTPModel loginOTPModel)? content,
    TResult Function(LoginOTPModel loginOTPModel, String? message)? success,
    TResult Function(LoginOTPModel loginOTPModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(loginOTPModel, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Loading value) loading,
    required TResult Function(_Content value) content,
    required TResult Function(_Success value) success,
    required TResult Function(_Failed value) failed,
  }) {
    return failed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Content value)? content,
    TResult? Function(_Success value)? success,
    TResult? Function(_Failed value)? failed,
  }) {
    return failed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Loading value)? loading,
    TResult Function(_Content value)? content,
    TResult Function(_Success value)? success,
    TResult Function(_Failed value)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(this);
    }
    return orElse();
  }
}

abstract class _Failed implements LoginOtpState {
  const factory _Failed(
      final LoginOTPModel loginOTPModel, final String message) = _$FailedImpl;

  @override
  LoginOTPModel get loginOTPModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
