// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logout_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LogoutState {
  LogoutModel get logoutModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LogoutModel logoutModel) loading,
    required TResult Function(LogoutModel logoutModel) content,
    required TResult Function(LogoutModel logoutModel, String? message) success,
    required TResult Function(LogoutModel logoutModel, String message) failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LogoutModel logoutModel)? loading,
    TResult? Function(LogoutModel logoutModel)? content,
    TResult? Function(LogoutModel logoutModel, String? message)? success,
    TResult? Function(LogoutModel logoutModel, String message)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LogoutModel logoutModel)? loading,
    TResult Function(LogoutModel logoutModel)? content,
    TResult Function(LogoutModel logoutModel, String? message)? success,
    TResult Function(LogoutModel logoutModel, String message)? failed,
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
  $LogoutStateCopyWith<LogoutState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LogoutStateCopyWith<$Res> {
  factory $LogoutStateCopyWith(
          LogoutState value, $Res Function(LogoutState) then) =
      _$LogoutStateCopyWithImpl<$Res, LogoutState>;
  @useResult
  $Res call({LogoutModel logoutModel});

  $LogoutModelCopyWith<$Res> get logoutModel;
}

/// @nodoc
class _$LogoutStateCopyWithImpl<$Res, $Val extends LogoutState>
    implements $LogoutStateCopyWith<$Res> {
  _$LogoutStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? logoutModel = null,
  }) {
    return _then(_value.copyWith(
      logoutModel: null == logoutModel
          ? _value.logoutModel
          : logoutModel // ignore: cast_nullable_to_non_nullable
              as LogoutModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LogoutModelCopyWith<$Res> get logoutModel {
    return $LogoutModelCopyWith<$Res>(_value.logoutModel, (value) {
      return _then(_value.copyWith(logoutModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $LogoutStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({LogoutModel logoutModel});

  @override
  $LogoutModelCopyWith<$Res> get logoutModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$LogoutStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? logoutModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == logoutModel
          ? _value.logoutModel
          : logoutModel // ignore: cast_nullable_to_non_nullable
              as LogoutModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.logoutModel);

  @override
  final LogoutModel logoutModel;

  @override
  String toString() {
    return 'LogoutState.loading(logoutModel: $logoutModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.logoutModel, logoutModel) ||
                other.logoutModel == logoutModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, logoutModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LogoutModel logoutModel) loading,
    required TResult Function(LogoutModel logoutModel) content,
    required TResult Function(LogoutModel logoutModel, String? message) success,
    required TResult Function(LogoutModel logoutModel, String message) failed,
  }) {
    return loading(logoutModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LogoutModel logoutModel)? loading,
    TResult? Function(LogoutModel logoutModel)? content,
    TResult? Function(LogoutModel logoutModel, String? message)? success,
    TResult? Function(LogoutModel logoutModel, String message)? failed,
  }) {
    return loading?.call(logoutModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LogoutModel logoutModel)? loading,
    TResult Function(LogoutModel logoutModel)? content,
    TResult Function(LogoutModel logoutModel, String? message)? success,
    TResult Function(LogoutModel logoutModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(logoutModel);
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

abstract class _Loading implements LogoutState {
  const factory _Loading(final LogoutModel logoutModel) = _$LoadingImpl;

  @override
  LogoutModel get logoutModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $LogoutStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({LogoutModel logoutModel});

  @override
  $LogoutModelCopyWith<$Res> get logoutModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$LogoutStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? logoutModel = null,
  }) {
    return _then(_$ContentImpl(
      null == logoutModel
          ? _value.logoutModel
          : logoutModel // ignore: cast_nullable_to_non_nullable
              as LogoutModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.logoutModel);

  @override
  final LogoutModel logoutModel;

  @override
  String toString() {
    return 'LogoutState.content(logoutModel: $logoutModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.logoutModel, logoutModel) ||
                other.logoutModel == logoutModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, logoutModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LogoutModel logoutModel) loading,
    required TResult Function(LogoutModel logoutModel) content,
    required TResult Function(LogoutModel logoutModel, String? message) success,
    required TResult Function(LogoutModel logoutModel, String message) failed,
  }) {
    return content(logoutModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LogoutModel logoutModel)? loading,
    TResult? Function(LogoutModel logoutModel)? content,
    TResult? Function(LogoutModel logoutModel, String? message)? success,
    TResult? Function(LogoutModel logoutModel, String message)? failed,
  }) {
    return content?.call(logoutModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LogoutModel logoutModel)? loading,
    TResult Function(LogoutModel logoutModel)? content,
    TResult Function(LogoutModel logoutModel, String? message)? success,
    TResult Function(LogoutModel logoutModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(logoutModel);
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

abstract class _Content implements LogoutState {
  const factory _Content(final LogoutModel logoutModel) = _$ContentImpl;

  @override
  LogoutModel get logoutModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $LogoutStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({LogoutModel logoutModel, String? message});

  @override
  $LogoutModelCopyWith<$Res> get logoutModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$LogoutStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? logoutModel = null,
    Object? message = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == logoutModel
          ? _value.logoutModel
          : logoutModel // ignore: cast_nullable_to_non_nullable
              as LogoutModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.logoutModel, this.message);

  @override
  final LogoutModel logoutModel;
  @override
  final String? message;

  @override
  String toString() {
    return 'LogoutState.success(logoutModel: $logoutModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.logoutModel, logoutModel) ||
                other.logoutModel == logoutModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, logoutModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LogoutModel logoutModel) loading,
    required TResult Function(LogoutModel logoutModel) content,
    required TResult Function(LogoutModel logoutModel, String? message) success,
    required TResult Function(LogoutModel logoutModel, String message) failed,
  }) {
    return success(logoutModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LogoutModel logoutModel)? loading,
    TResult? Function(LogoutModel logoutModel)? content,
    TResult? Function(LogoutModel logoutModel, String? message)? success,
    TResult? Function(LogoutModel logoutModel, String message)? failed,
  }) {
    return success?.call(logoutModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LogoutModel logoutModel)? loading,
    TResult Function(LogoutModel logoutModel)? content,
    TResult Function(LogoutModel logoutModel, String? message)? success,
    TResult Function(LogoutModel logoutModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(logoutModel, message);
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

abstract class _Success implements LogoutState {
  const factory _Success(final LogoutModel logoutModel, final String? message) =
      _$SuccessImpl;

  @override
  LogoutModel get logoutModel;
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $LogoutStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({LogoutModel logoutModel, String message});

  @override
  $LogoutModelCopyWith<$Res> get logoutModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$LogoutStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? logoutModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == logoutModel
          ? _value.logoutModel
          : logoutModel // ignore: cast_nullable_to_non_nullable
              as LogoutModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.logoutModel, this.message);

  @override
  final LogoutModel logoutModel;
  @override
  final String message;

  @override
  String toString() {
    return 'LogoutState.failed(logoutModel: $logoutModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.logoutModel, logoutModel) ||
                other.logoutModel == logoutModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, logoutModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LogoutModel logoutModel) loading,
    required TResult Function(LogoutModel logoutModel) content,
    required TResult Function(LogoutModel logoutModel, String? message) success,
    required TResult Function(LogoutModel logoutModel, String message) failed,
  }) {
    return failed(logoutModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LogoutModel logoutModel)? loading,
    TResult? Function(LogoutModel logoutModel)? content,
    TResult? Function(LogoutModel logoutModel, String? message)? success,
    TResult? Function(LogoutModel logoutModel, String message)? failed,
  }) {
    return failed?.call(logoutModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LogoutModel logoutModel)? loading,
    TResult Function(LogoutModel logoutModel)? content,
    TResult Function(LogoutModel logoutModel, String? message)? success,
    TResult Function(LogoutModel logoutModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(logoutModel, message);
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

abstract class _Failed implements LogoutState {
  const factory _Failed(final LogoutModel logoutModel, final String message) =
      _$FailedImpl;

  @override
  LogoutModel get logoutModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
