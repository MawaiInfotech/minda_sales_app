// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forget_password_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ForgetPasswordState {
  ForgetPasswordModel get forgetPasswordModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ForgetPasswordModel forgetPasswordModel) loading,
    required TResult Function(ForgetPasswordModel forgetPasswordModel) content,
    required TResult Function(
            ForgetPasswordModel forgetPasswordModel, String? message)
        success,
    required TResult Function(
            ForgetPasswordModel forgetPasswordModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ForgetPasswordModel forgetPasswordModel)? loading,
    TResult? Function(ForgetPasswordModel forgetPasswordModel)? content,
    TResult? Function(ForgetPasswordModel forgetPasswordModel, String? message)?
        success,
    TResult? Function(ForgetPasswordModel forgetPasswordModel, String message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ForgetPasswordModel forgetPasswordModel)? loading,
    TResult Function(ForgetPasswordModel forgetPasswordModel)? content,
    TResult Function(ForgetPasswordModel forgetPasswordModel, String? message)?
        success,
    TResult Function(ForgetPasswordModel forgetPasswordModel, String message)?
        failed,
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
  $ForgetPasswordStateCopyWith<ForgetPasswordState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ForgetPasswordStateCopyWith<$Res> {
  factory $ForgetPasswordStateCopyWith(
          ForgetPasswordState value, $Res Function(ForgetPasswordState) then) =
      _$ForgetPasswordStateCopyWithImpl<$Res, ForgetPasswordState>;
  @useResult
  $Res call({ForgetPasswordModel forgetPasswordModel});

  $ForgetPasswordModelCopyWith<$Res> get forgetPasswordModel;
}

/// @nodoc
class _$ForgetPasswordStateCopyWithImpl<$Res, $Val extends ForgetPasswordState>
    implements $ForgetPasswordStateCopyWith<$Res> {
  _$ForgetPasswordStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? forgetPasswordModel = null,
  }) {
    return _then(_value.copyWith(
      forgetPasswordModel: null == forgetPasswordModel
          ? _value.forgetPasswordModel
          : forgetPasswordModel // ignore: cast_nullable_to_non_nullable
              as ForgetPasswordModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ForgetPasswordModelCopyWith<$Res> get forgetPasswordModel {
    return $ForgetPasswordModelCopyWith<$Res>(_value.forgetPasswordModel,
        (value) {
      return _then(_value.copyWith(forgetPasswordModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $ForgetPasswordStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ForgetPasswordModel forgetPasswordModel});

  @override
  $ForgetPasswordModelCopyWith<$Res> get forgetPasswordModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$ForgetPasswordStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? forgetPasswordModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == forgetPasswordModel
          ? _value.forgetPasswordModel
          : forgetPasswordModel // ignore: cast_nullable_to_non_nullable
              as ForgetPasswordModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.forgetPasswordModel);

  @override
  final ForgetPasswordModel forgetPasswordModel;

  @override
  String toString() {
    return 'ForgetPasswordState.loading(forgetPasswordModel: $forgetPasswordModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.forgetPasswordModel, forgetPasswordModel) ||
                other.forgetPasswordModel == forgetPasswordModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, forgetPasswordModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ForgetPasswordModel forgetPasswordModel) loading,
    required TResult Function(ForgetPasswordModel forgetPasswordModel) content,
    required TResult Function(
            ForgetPasswordModel forgetPasswordModel, String? message)
        success,
    required TResult Function(
            ForgetPasswordModel forgetPasswordModel, String message)
        failed,
  }) {
    return loading(forgetPasswordModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ForgetPasswordModel forgetPasswordModel)? loading,
    TResult? Function(ForgetPasswordModel forgetPasswordModel)? content,
    TResult? Function(ForgetPasswordModel forgetPasswordModel, String? message)?
        success,
    TResult? Function(ForgetPasswordModel forgetPasswordModel, String message)?
        failed,
  }) {
    return loading?.call(forgetPasswordModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ForgetPasswordModel forgetPasswordModel)? loading,
    TResult Function(ForgetPasswordModel forgetPasswordModel)? content,
    TResult Function(ForgetPasswordModel forgetPasswordModel, String? message)?
        success,
    TResult Function(ForgetPasswordModel forgetPasswordModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(forgetPasswordModel);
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

abstract class _Loading implements ForgetPasswordState {
  const factory _Loading(final ForgetPasswordModel forgetPasswordModel) =
      _$LoadingImpl;

  @override
  ForgetPasswordModel get forgetPasswordModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $ForgetPasswordStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ForgetPasswordModel forgetPasswordModel});

  @override
  $ForgetPasswordModelCopyWith<$Res> get forgetPasswordModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$ForgetPasswordStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? forgetPasswordModel = null,
  }) {
    return _then(_$ContentImpl(
      null == forgetPasswordModel
          ? _value.forgetPasswordModel
          : forgetPasswordModel // ignore: cast_nullable_to_non_nullable
              as ForgetPasswordModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.forgetPasswordModel);

  @override
  final ForgetPasswordModel forgetPasswordModel;

  @override
  String toString() {
    return 'ForgetPasswordState.content(forgetPasswordModel: $forgetPasswordModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.forgetPasswordModel, forgetPasswordModel) ||
                other.forgetPasswordModel == forgetPasswordModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, forgetPasswordModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ForgetPasswordModel forgetPasswordModel) loading,
    required TResult Function(ForgetPasswordModel forgetPasswordModel) content,
    required TResult Function(
            ForgetPasswordModel forgetPasswordModel, String? message)
        success,
    required TResult Function(
            ForgetPasswordModel forgetPasswordModel, String message)
        failed,
  }) {
    return content(forgetPasswordModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ForgetPasswordModel forgetPasswordModel)? loading,
    TResult? Function(ForgetPasswordModel forgetPasswordModel)? content,
    TResult? Function(ForgetPasswordModel forgetPasswordModel, String? message)?
        success,
    TResult? Function(ForgetPasswordModel forgetPasswordModel, String message)?
        failed,
  }) {
    return content?.call(forgetPasswordModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ForgetPasswordModel forgetPasswordModel)? loading,
    TResult Function(ForgetPasswordModel forgetPasswordModel)? content,
    TResult Function(ForgetPasswordModel forgetPasswordModel, String? message)?
        success,
    TResult Function(ForgetPasswordModel forgetPasswordModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(forgetPasswordModel);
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

abstract class _Content implements ForgetPasswordState {
  const factory _Content(final ForgetPasswordModel forgetPasswordModel) =
      _$ContentImpl;

  @override
  ForgetPasswordModel get forgetPasswordModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $ForgetPasswordStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ForgetPasswordModel forgetPasswordModel, String? message});

  @override
  $ForgetPasswordModelCopyWith<$Res> get forgetPasswordModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$ForgetPasswordStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? forgetPasswordModel = null,
    Object? message = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == forgetPasswordModel
          ? _value.forgetPasswordModel
          : forgetPasswordModel // ignore: cast_nullable_to_non_nullable
              as ForgetPasswordModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.forgetPasswordModel, this.message);

  @override
  final ForgetPasswordModel forgetPasswordModel;
  @override
  final String? message;

  @override
  String toString() {
    return 'ForgetPasswordState.success(forgetPasswordModel: $forgetPasswordModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.forgetPasswordModel, forgetPasswordModel) ||
                other.forgetPasswordModel == forgetPasswordModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, forgetPasswordModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ForgetPasswordModel forgetPasswordModel) loading,
    required TResult Function(ForgetPasswordModel forgetPasswordModel) content,
    required TResult Function(
            ForgetPasswordModel forgetPasswordModel, String? message)
        success,
    required TResult Function(
            ForgetPasswordModel forgetPasswordModel, String message)
        failed,
  }) {
    return success(forgetPasswordModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ForgetPasswordModel forgetPasswordModel)? loading,
    TResult? Function(ForgetPasswordModel forgetPasswordModel)? content,
    TResult? Function(ForgetPasswordModel forgetPasswordModel, String? message)?
        success,
    TResult? Function(ForgetPasswordModel forgetPasswordModel, String message)?
        failed,
  }) {
    return success?.call(forgetPasswordModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ForgetPasswordModel forgetPasswordModel)? loading,
    TResult Function(ForgetPasswordModel forgetPasswordModel)? content,
    TResult Function(ForgetPasswordModel forgetPasswordModel, String? message)?
        success,
    TResult Function(ForgetPasswordModel forgetPasswordModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(forgetPasswordModel, message);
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

abstract class _Success implements ForgetPasswordState {
  const factory _Success(final ForgetPasswordModel forgetPasswordModel,
      final String? message) = _$SuccessImpl;

  @override
  ForgetPasswordModel get forgetPasswordModel;
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $ForgetPasswordStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ForgetPasswordModel forgetPasswordModel, String message});

  @override
  $ForgetPasswordModelCopyWith<$Res> get forgetPasswordModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$ForgetPasswordStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? forgetPasswordModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == forgetPasswordModel
          ? _value.forgetPasswordModel
          : forgetPasswordModel // ignore: cast_nullable_to_non_nullable
              as ForgetPasswordModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.forgetPasswordModel, this.message);

  @override
  final ForgetPasswordModel forgetPasswordModel;
  @override
  final String message;

  @override
  String toString() {
    return 'ForgetPasswordState.failed(forgetPasswordModel: $forgetPasswordModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.forgetPasswordModel, forgetPasswordModel) ||
                other.forgetPasswordModel == forgetPasswordModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, forgetPasswordModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ForgetPasswordModel forgetPasswordModel) loading,
    required TResult Function(ForgetPasswordModel forgetPasswordModel) content,
    required TResult Function(
            ForgetPasswordModel forgetPasswordModel, String? message)
        success,
    required TResult Function(
            ForgetPasswordModel forgetPasswordModel, String message)
        failed,
  }) {
    return failed(forgetPasswordModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ForgetPasswordModel forgetPasswordModel)? loading,
    TResult? Function(ForgetPasswordModel forgetPasswordModel)? content,
    TResult? Function(ForgetPasswordModel forgetPasswordModel, String? message)?
        success,
    TResult? Function(ForgetPasswordModel forgetPasswordModel, String message)?
        failed,
  }) {
    return failed?.call(forgetPasswordModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ForgetPasswordModel forgetPasswordModel)? loading,
    TResult Function(ForgetPasswordModel forgetPasswordModel)? content,
    TResult Function(ForgetPasswordModel forgetPasswordModel, String? message)?
        success,
    TResult Function(ForgetPasswordModel forgetPasswordModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(forgetPasswordModel, message);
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

abstract class _Failed implements ForgetPasswordState {
  const factory _Failed(
          final ForgetPasswordModel forgetPasswordModel, final String message) =
      _$FailedImpl;

  @override
  ForgetPasswordModel get forgetPasswordModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
