// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_chart_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DeviceChartState {
  DeviceChartModel get deviceChartModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DeviceChartModel deviceChartModel) loading,
    required TResult Function(DeviceChartModel deviceChartModel) content,
    required TResult Function(DeviceChartModel deviceChartModel) success,
    required TResult Function(DeviceChartModel deviceChartModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DeviceChartModel deviceChartModel)? loading,
    TResult? Function(DeviceChartModel deviceChartModel)? content,
    TResult? Function(DeviceChartModel deviceChartModel)? success,
    TResult? Function(DeviceChartModel deviceChartModel, String message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DeviceChartModel deviceChartModel)? loading,
    TResult Function(DeviceChartModel deviceChartModel)? content,
    TResult Function(DeviceChartModel deviceChartModel)? success,
    TResult Function(DeviceChartModel deviceChartModel, String message)? failed,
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
  $DeviceChartStateCopyWith<DeviceChartState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceChartStateCopyWith<$Res> {
  factory $DeviceChartStateCopyWith(
          DeviceChartState value, $Res Function(DeviceChartState) then) =
      _$DeviceChartStateCopyWithImpl<$Res, DeviceChartState>;
  @useResult
  $Res call({DeviceChartModel deviceChartModel});

  $DeviceChartModelCopyWith<$Res> get deviceChartModel;
}

/// @nodoc
class _$DeviceChartStateCopyWithImpl<$Res, $Val extends DeviceChartState>
    implements $DeviceChartStateCopyWith<$Res> {
  _$DeviceChartStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceChartModel = null,
  }) {
    return _then(_value.copyWith(
      deviceChartModel: null == deviceChartModel
          ? _value.deviceChartModel
          : deviceChartModel // ignore: cast_nullable_to_non_nullable
              as DeviceChartModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DeviceChartModelCopyWith<$Res> get deviceChartModel {
    return $DeviceChartModelCopyWith<$Res>(_value.deviceChartModel, (value) {
      return _then(_value.copyWith(deviceChartModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $DeviceChartStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DeviceChartModel deviceChartModel});

  @override
  $DeviceChartModelCopyWith<$Res> get deviceChartModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$DeviceChartStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceChartModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == deviceChartModel
          ? _value.deviceChartModel
          : deviceChartModel // ignore: cast_nullable_to_non_nullable
              as DeviceChartModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.deviceChartModel);

  @override
  final DeviceChartModel deviceChartModel;

  @override
  String toString() {
    return 'DeviceChartState.loading(deviceChartModel: $deviceChartModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.deviceChartModel, deviceChartModel) ||
                other.deviceChartModel == deviceChartModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deviceChartModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DeviceChartModel deviceChartModel) loading,
    required TResult Function(DeviceChartModel deviceChartModel) content,
    required TResult Function(DeviceChartModel deviceChartModel) success,
    required TResult Function(DeviceChartModel deviceChartModel, String message)
        failed,
  }) {
    return loading(deviceChartModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DeviceChartModel deviceChartModel)? loading,
    TResult? Function(DeviceChartModel deviceChartModel)? content,
    TResult? Function(DeviceChartModel deviceChartModel)? success,
    TResult? Function(DeviceChartModel deviceChartModel, String message)?
        failed,
  }) {
    return loading?.call(deviceChartModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DeviceChartModel deviceChartModel)? loading,
    TResult Function(DeviceChartModel deviceChartModel)? content,
    TResult Function(DeviceChartModel deviceChartModel)? success,
    TResult Function(DeviceChartModel deviceChartModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(deviceChartModel);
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

abstract class _Loading implements DeviceChartState {
  const factory _Loading(final DeviceChartModel deviceChartModel) =
      _$LoadingImpl;

  @override
  DeviceChartModel get deviceChartModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $DeviceChartStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DeviceChartModel deviceChartModel});

  @override
  $DeviceChartModelCopyWith<$Res> get deviceChartModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$DeviceChartStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceChartModel = null,
  }) {
    return _then(_$ContentImpl(
      null == deviceChartModel
          ? _value.deviceChartModel
          : deviceChartModel // ignore: cast_nullable_to_non_nullable
              as DeviceChartModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.deviceChartModel);

  @override
  final DeviceChartModel deviceChartModel;

  @override
  String toString() {
    return 'DeviceChartState.content(deviceChartModel: $deviceChartModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.deviceChartModel, deviceChartModel) ||
                other.deviceChartModel == deviceChartModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deviceChartModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DeviceChartModel deviceChartModel) loading,
    required TResult Function(DeviceChartModel deviceChartModel) content,
    required TResult Function(DeviceChartModel deviceChartModel) success,
    required TResult Function(DeviceChartModel deviceChartModel, String message)
        failed,
  }) {
    return content(deviceChartModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DeviceChartModel deviceChartModel)? loading,
    TResult? Function(DeviceChartModel deviceChartModel)? content,
    TResult? Function(DeviceChartModel deviceChartModel)? success,
    TResult? Function(DeviceChartModel deviceChartModel, String message)?
        failed,
  }) {
    return content?.call(deviceChartModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DeviceChartModel deviceChartModel)? loading,
    TResult Function(DeviceChartModel deviceChartModel)? content,
    TResult Function(DeviceChartModel deviceChartModel)? success,
    TResult Function(DeviceChartModel deviceChartModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(deviceChartModel);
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

abstract class _Content implements DeviceChartState {
  const factory _Content(final DeviceChartModel deviceChartModel) =
      _$ContentImpl;

  @override
  DeviceChartModel get deviceChartModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $DeviceChartStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DeviceChartModel deviceChartModel});

  @override
  $DeviceChartModelCopyWith<$Res> get deviceChartModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$DeviceChartStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceChartModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == deviceChartModel
          ? _value.deviceChartModel
          : deviceChartModel // ignore: cast_nullable_to_non_nullable
              as DeviceChartModel,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.deviceChartModel);

  @override
  final DeviceChartModel deviceChartModel;

  @override
  String toString() {
    return 'DeviceChartState.success(deviceChartModel: $deviceChartModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.deviceChartModel, deviceChartModel) ||
                other.deviceChartModel == deviceChartModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deviceChartModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DeviceChartModel deviceChartModel) loading,
    required TResult Function(DeviceChartModel deviceChartModel) content,
    required TResult Function(DeviceChartModel deviceChartModel) success,
    required TResult Function(DeviceChartModel deviceChartModel, String message)
        failed,
  }) {
    return success(deviceChartModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DeviceChartModel deviceChartModel)? loading,
    TResult? Function(DeviceChartModel deviceChartModel)? content,
    TResult? Function(DeviceChartModel deviceChartModel)? success,
    TResult? Function(DeviceChartModel deviceChartModel, String message)?
        failed,
  }) {
    return success?.call(deviceChartModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DeviceChartModel deviceChartModel)? loading,
    TResult Function(DeviceChartModel deviceChartModel)? content,
    TResult Function(DeviceChartModel deviceChartModel)? success,
    TResult Function(DeviceChartModel deviceChartModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(deviceChartModel);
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

abstract class _Success implements DeviceChartState {
  const factory _Success(final DeviceChartModel deviceChartModel) =
      _$SuccessImpl;

  @override
  DeviceChartModel get deviceChartModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $DeviceChartStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DeviceChartModel deviceChartModel, String message});

  @override
  $DeviceChartModelCopyWith<$Res> get deviceChartModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$DeviceChartStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceChartModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == deviceChartModel
          ? _value.deviceChartModel
          : deviceChartModel // ignore: cast_nullable_to_non_nullable
              as DeviceChartModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.deviceChartModel, this.message);

  @override
  final DeviceChartModel deviceChartModel;
  @override
  final String message;

  @override
  String toString() {
    return 'DeviceChartState.failed(deviceChartModel: $deviceChartModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.deviceChartModel, deviceChartModel) ||
                other.deviceChartModel == deviceChartModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deviceChartModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DeviceChartModel deviceChartModel) loading,
    required TResult Function(DeviceChartModel deviceChartModel) content,
    required TResult Function(DeviceChartModel deviceChartModel) success,
    required TResult Function(DeviceChartModel deviceChartModel, String message)
        failed,
  }) {
    return failed(deviceChartModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DeviceChartModel deviceChartModel)? loading,
    TResult? Function(DeviceChartModel deviceChartModel)? content,
    TResult? Function(DeviceChartModel deviceChartModel)? success,
    TResult? Function(DeviceChartModel deviceChartModel, String message)?
        failed,
  }) {
    return failed?.call(deviceChartModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DeviceChartModel deviceChartModel)? loading,
    TResult Function(DeviceChartModel deviceChartModel)? content,
    TResult Function(DeviceChartModel deviceChartModel)? success,
    TResult Function(DeviceChartModel deviceChartModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(deviceChartModel, message);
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

abstract class _Failed implements DeviceChartState {
  const factory _Failed(
          final DeviceChartModel deviceChartModel, final String message) =
      _$FailedImpl;

  @override
  DeviceChartModel get deviceChartModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
