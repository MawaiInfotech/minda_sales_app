// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'otp_verify_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$OtpVerifyState {
  OtpVerifyModel get otpVerifyModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(OtpVerifyModel otpVerifyModel) loading,
    required TResult Function(OtpVerifyModel otpVerifyModel) content,
    required TResult Function(OtpVerifyModel otpVerifyModel, String? message)
        success,
    required TResult Function(OtpVerifyModel otpVerifyModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OtpVerifyModel otpVerifyModel)? loading,
    TResult? Function(OtpVerifyModel otpVerifyModel)? content,
    TResult? Function(OtpVerifyModel otpVerifyModel, String? message)? success,
    TResult? Function(OtpVerifyModel otpVerifyModel, String message)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OtpVerifyModel otpVerifyModel)? loading,
    TResult Function(OtpVerifyModel otpVerifyModel)? content,
    TResult Function(OtpVerifyModel otpVerifyModel, String? message)? success,
    TResult Function(OtpVerifyModel otpVerifyModel, String message)? failed,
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
  $OtpVerifyStateCopyWith<OtpVerifyState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OtpVerifyStateCopyWith<$Res> {
  factory $OtpVerifyStateCopyWith(
          OtpVerifyState value, $Res Function(OtpVerifyState) then) =
      _$OtpVerifyStateCopyWithImpl<$Res, OtpVerifyState>;
  @useResult
  $Res call({OtpVerifyModel otpVerifyModel});

  $OtpVerifyModelCopyWith<$Res> get otpVerifyModel;
}

/// @nodoc
class _$OtpVerifyStateCopyWithImpl<$Res, $Val extends OtpVerifyState>
    implements $OtpVerifyStateCopyWith<$Res> {
  _$OtpVerifyStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpVerifyModel = null,
  }) {
    return _then(_value.copyWith(
      otpVerifyModel: null == otpVerifyModel
          ? _value.otpVerifyModel
          : otpVerifyModel // ignore: cast_nullable_to_non_nullable
              as OtpVerifyModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OtpVerifyModelCopyWith<$Res> get otpVerifyModel {
    return $OtpVerifyModelCopyWith<$Res>(_value.otpVerifyModel, (value) {
      return _then(_value.copyWith(otpVerifyModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $OtpVerifyStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({OtpVerifyModel otpVerifyModel});

  @override
  $OtpVerifyModelCopyWith<$Res> get otpVerifyModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$OtpVerifyStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpVerifyModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == otpVerifyModel
          ? _value.otpVerifyModel
          : otpVerifyModel // ignore: cast_nullable_to_non_nullable
              as OtpVerifyModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.otpVerifyModel);

  @override
  final OtpVerifyModel otpVerifyModel;

  @override
  String toString() {
    return 'OtpVerifyState.loading(otpVerifyModel: $otpVerifyModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.otpVerifyModel, otpVerifyModel) ||
                other.otpVerifyModel == otpVerifyModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, otpVerifyModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(OtpVerifyModel otpVerifyModel) loading,
    required TResult Function(OtpVerifyModel otpVerifyModel) content,
    required TResult Function(OtpVerifyModel otpVerifyModel, String? message)
        success,
    required TResult Function(OtpVerifyModel otpVerifyModel, String message)
        failed,
  }) {
    return loading(otpVerifyModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OtpVerifyModel otpVerifyModel)? loading,
    TResult? Function(OtpVerifyModel otpVerifyModel)? content,
    TResult? Function(OtpVerifyModel otpVerifyModel, String? message)? success,
    TResult? Function(OtpVerifyModel otpVerifyModel, String message)? failed,
  }) {
    return loading?.call(otpVerifyModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OtpVerifyModel otpVerifyModel)? loading,
    TResult Function(OtpVerifyModel otpVerifyModel)? content,
    TResult Function(OtpVerifyModel otpVerifyModel, String? message)? success,
    TResult Function(OtpVerifyModel otpVerifyModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(otpVerifyModel);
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

abstract class _Loading implements OtpVerifyState {
  const factory _Loading(final OtpVerifyModel otpVerifyModel) = _$LoadingImpl;

  @override
  OtpVerifyModel get otpVerifyModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $OtpVerifyStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({OtpVerifyModel otpVerifyModel});

  @override
  $OtpVerifyModelCopyWith<$Res> get otpVerifyModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$OtpVerifyStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpVerifyModel = null,
  }) {
    return _then(_$ContentImpl(
      null == otpVerifyModel
          ? _value.otpVerifyModel
          : otpVerifyModel // ignore: cast_nullable_to_non_nullable
              as OtpVerifyModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.otpVerifyModel);

  @override
  final OtpVerifyModel otpVerifyModel;

  @override
  String toString() {
    return 'OtpVerifyState.content(otpVerifyModel: $otpVerifyModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.otpVerifyModel, otpVerifyModel) ||
                other.otpVerifyModel == otpVerifyModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, otpVerifyModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(OtpVerifyModel otpVerifyModel) loading,
    required TResult Function(OtpVerifyModel otpVerifyModel) content,
    required TResult Function(OtpVerifyModel otpVerifyModel, String? message)
        success,
    required TResult Function(OtpVerifyModel otpVerifyModel, String message)
        failed,
  }) {
    return content(otpVerifyModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OtpVerifyModel otpVerifyModel)? loading,
    TResult? Function(OtpVerifyModel otpVerifyModel)? content,
    TResult? Function(OtpVerifyModel otpVerifyModel, String? message)? success,
    TResult? Function(OtpVerifyModel otpVerifyModel, String message)? failed,
  }) {
    return content?.call(otpVerifyModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OtpVerifyModel otpVerifyModel)? loading,
    TResult Function(OtpVerifyModel otpVerifyModel)? content,
    TResult Function(OtpVerifyModel otpVerifyModel, String? message)? success,
    TResult Function(OtpVerifyModel otpVerifyModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(otpVerifyModel);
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

abstract class _Content implements OtpVerifyState {
  const factory _Content(final OtpVerifyModel otpVerifyModel) = _$ContentImpl;

  @override
  OtpVerifyModel get otpVerifyModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $OtpVerifyStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({OtpVerifyModel otpVerifyModel, String? message});

  @override
  $OtpVerifyModelCopyWith<$Res> get otpVerifyModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$OtpVerifyStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpVerifyModel = null,
    Object? message = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == otpVerifyModel
          ? _value.otpVerifyModel
          : otpVerifyModel // ignore: cast_nullable_to_non_nullable
              as OtpVerifyModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.otpVerifyModel, this.message);

  @override
  final OtpVerifyModel otpVerifyModel;
  @override
  final String? message;

  @override
  String toString() {
    return 'OtpVerifyState.success(otpVerifyModel: $otpVerifyModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.otpVerifyModel, otpVerifyModel) ||
                other.otpVerifyModel == otpVerifyModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, otpVerifyModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(OtpVerifyModel otpVerifyModel) loading,
    required TResult Function(OtpVerifyModel otpVerifyModel) content,
    required TResult Function(OtpVerifyModel otpVerifyModel, String? message)
        success,
    required TResult Function(OtpVerifyModel otpVerifyModel, String message)
        failed,
  }) {
    return success(otpVerifyModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OtpVerifyModel otpVerifyModel)? loading,
    TResult? Function(OtpVerifyModel otpVerifyModel)? content,
    TResult? Function(OtpVerifyModel otpVerifyModel, String? message)? success,
    TResult? Function(OtpVerifyModel otpVerifyModel, String message)? failed,
  }) {
    return success?.call(otpVerifyModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OtpVerifyModel otpVerifyModel)? loading,
    TResult Function(OtpVerifyModel otpVerifyModel)? content,
    TResult Function(OtpVerifyModel otpVerifyModel, String? message)? success,
    TResult Function(OtpVerifyModel otpVerifyModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(otpVerifyModel, message);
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

abstract class _Success implements OtpVerifyState {
  const factory _Success(
          final OtpVerifyModel otpVerifyModel, final String? message) =
      _$SuccessImpl;

  @override
  OtpVerifyModel get otpVerifyModel;
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $OtpVerifyStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({OtpVerifyModel otpVerifyModel, String message});

  @override
  $OtpVerifyModelCopyWith<$Res> get otpVerifyModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$OtpVerifyStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otpVerifyModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == otpVerifyModel
          ? _value.otpVerifyModel
          : otpVerifyModel // ignore: cast_nullable_to_non_nullable
              as OtpVerifyModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.otpVerifyModel, this.message);

  @override
  final OtpVerifyModel otpVerifyModel;
  @override
  final String message;

  @override
  String toString() {
    return 'OtpVerifyState.failed(otpVerifyModel: $otpVerifyModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.otpVerifyModel, otpVerifyModel) ||
                other.otpVerifyModel == otpVerifyModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, otpVerifyModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(OtpVerifyModel otpVerifyModel) loading,
    required TResult Function(OtpVerifyModel otpVerifyModel) content,
    required TResult Function(OtpVerifyModel otpVerifyModel, String? message)
        success,
    required TResult Function(OtpVerifyModel otpVerifyModel, String message)
        failed,
  }) {
    return failed(otpVerifyModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OtpVerifyModel otpVerifyModel)? loading,
    TResult? Function(OtpVerifyModel otpVerifyModel)? content,
    TResult? Function(OtpVerifyModel otpVerifyModel, String? message)? success,
    TResult? Function(OtpVerifyModel otpVerifyModel, String message)? failed,
  }) {
    return failed?.call(otpVerifyModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OtpVerifyModel otpVerifyModel)? loading,
    TResult Function(OtpVerifyModel otpVerifyModel)? content,
    TResult Function(OtpVerifyModel otpVerifyModel, String? message)? success,
    TResult Function(OtpVerifyModel otpVerifyModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(otpVerifyModel, message);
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

abstract class _Failed implements OtpVerifyState {
  const factory _Failed(
      final OtpVerifyModel otpVerifyModel, final String message) = _$FailedImpl;

  @override
  OtpVerifyModel get otpVerifyModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
