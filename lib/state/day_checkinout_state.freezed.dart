// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day_checkinout_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DayCheckInOutState {
  DayCheckInOutModel get dayCheckInOutModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) loading,
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) content,
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) success,
    required TResult Function(
            DayCheckInOutModel dayCheckInOutModel, dynamic message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? loading,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? content,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? success,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel, dynamic message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? loading,
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? content,
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? success,
    TResult Function(DayCheckInOutModel dayCheckInOutModel, dynamic message)?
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
  $DayCheckInOutStateCopyWith<DayCheckInOutState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DayCheckInOutStateCopyWith<$Res> {
  factory $DayCheckInOutStateCopyWith(
          DayCheckInOutState value, $Res Function(DayCheckInOutState) then) =
      _$DayCheckInOutStateCopyWithImpl<$Res, DayCheckInOutState>;
  @useResult
  $Res call({DayCheckInOutModel dayCheckInOutModel});

  $DayCheckInOutModelCopyWith<$Res> get dayCheckInOutModel;
}

/// @nodoc
class _$DayCheckInOutStateCopyWithImpl<$Res, $Val extends DayCheckInOutState>
    implements $DayCheckInOutStateCopyWith<$Res> {
  _$DayCheckInOutStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayCheckInOutModel = null,
  }) {
    return _then(_value.copyWith(
      dayCheckInOutModel: null == dayCheckInOutModel
          ? _value.dayCheckInOutModel
          : dayCheckInOutModel // ignore: cast_nullable_to_non_nullable
              as DayCheckInOutModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DayCheckInOutModelCopyWith<$Res> get dayCheckInOutModel {
    return $DayCheckInOutModelCopyWith<$Res>(_value.dayCheckInOutModel,
        (value) {
      return _then(_value.copyWith(dayCheckInOutModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $DayCheckInOutStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DayCheckInOutModel dayCheckInOutModel});

  @override
  $DayCheckInOutModelCopyWith<$Res> get dayCheckInOutModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$DayCheckInOutStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayCheckInOutModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == dayCheckInOutModel
          ? _value.dayCheckInOutModel
          : dayCheckInOutModel // ignore: cast_nullable_to_non_nullable
              as DayCheckInOutModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.dayCheckInOutModel);

  @override
  final DayCheckInOutModel dayCheckInOutModel;

  @override
  String toString() {
    return 'DayCheckInOutState.loading(dayCheckInOutModel: $dayCheckInOutModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.dayCheckInOutModel, dayCheckInOutModel) ||
                other.dayCheckInOutModel == dayCheckInOutModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dayCheckInOutModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) loading,
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) content,
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) success,
    required TResult Function(
            DayCheckInOutModel dayCheckInOutModel, dynamic message)
        failed,
  }) {
    return loading(dayCheckInOutModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? loading,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? content,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? success,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel, dynamic message)?
        failed,
  }) {
    return loading?.call(dayCheckInOutModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? loading,
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? content,
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? success,
    TResult Function(DayCheckInOutModel dayCheckInOutModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(dayCheckInOutModel);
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

abstract class _Loading implements DayCheckInOutState {
  const factory _Loading(final DayCheckInOutModel dayCheckInOutModel) =
      _$LoadingImpl;

  @override
  DayCheckInOutModel get dayCheckInOutModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $DayCheckInOutStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DayCheckInOutModel dayCheckInOutModel});

  @override
  $DayCheckInOutModelCopyWith<$Res> get dayCheckInOutModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$DayCheckInOutStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayCheckInOutModel = null,
  }) {
    return _then(_$ContentImpl(
      null == dayCheckInOutModel
          ? _value.dayCheckInOutModel
          : dayCheckInOutModel // ignore: cast_nullable_to_non_nullable
              as DayCheckInOutModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.dayCheckInOutModel);

  @override
  final DayCheckInOutModel dayCheckInOutModel;

  @override
  String toString() {
    return 'DayCheckInOutState.content(dayCheckInOutModel: $dayCheckInOutModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.dayCheckInOutModel, dayCheckInOutModel) ||
                other.dayCheckInOutModel == dayCheckInOutModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dayCheckInOutModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) loading,
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) content,
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) success,
    required TResult Function(
            DayCheckInOutModel dayCheckInOutModel, dynamic message)
        failed,
  }) {
    return content(dayCheckInOutModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? loading,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? content,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? success,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel, dynamic message)?
        failed,
  }) {
    return content?.call(dayCheckInOutModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? loading,
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? content,
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? success,
    TResult Function(DayCheckInOutModel dayCheckInOutModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(dayCheckInOutModel);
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

abstract class _Content implements DayCheckInOutState {
  const factory _Content(final DayCheckInOutModel dayCheckInOutModel) =
      _$ContentImpl;

  @override
  DayCheckInOutModel get dayCheckInOutModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $DayCheckInOutStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DayCheckInOutModel dayCheckInOutModel});

  @override
  $DayCheckInOutModelCopyWith<$Res> get dayCheckInOutModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$DayCheckInOutStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayCheckInOutModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == dayCheckInOutModel
          ? _value.dayCheckInOutModel
          : dayCheckInOutModel // ignore: cast_nullable_to_non_nullable
              as DayCheckInOutModel,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.dayCheckInOutModel);

  @override
  final DayCheckInOutModel dayCheckInOutModel;

  @override
  String toString() {
    return 'DayCheckInOutState.success(dayCheckInOutModel: $dayCheckInOutModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.dayCheckInOutModel, dayCheckInOutModel) ||
                other.dayCheckInOutModel == dayCheckInOutModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dayCheckInOutModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) loading,
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) content,
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) success,
    required TResult Function(
            DayCheckInOutModel dayCheckInOutModel, dynamic message)
        failed,
  }) {
    return success(dayCheckInOutModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? loading,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? content,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? success,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel, dynamic message)?
        failed,
  }) {
    return success?.call(dayCheckInOutModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? loading,
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? content,
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? success,
    TResult Function(DayCheckInOutModel dayCheckInOutModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(dayCheckInOutModel);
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

abstract class _Success implements DayCheckInOutState {
  const factory _Success(final DayCheckInOutModel dayCheckInOutModel) =
      _$SuccessImpl;

  @override
  DayCheckInOutModel get dayCheckInOutModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $DayCheckInOutStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DayCheckInOutModel dayCheckInOutModel, dynamic message});

  @override
  $DayCheckInOutModelCopyWith<$Res> get dayCheckInOutModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$DayCheckInOutStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayCheckInOutModel = null,
    Object? message = freezed,
  }) {
    return _then(_$FailedImpl(
      null == dayCheckInOutModel
          ? _value.dayCheckInOutModel
          : dayCheckInOutModel // ignore: cast_nullable_to_non_nullable
              as DayCheckInOutModel,
      freezed == message ? _value.message! : message,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.dayCheckInOutModel, this.message);

  @override
  final DayCheckInOutModel dayCheckInOutModel;
  @override
  final dynamic message;

  @override
  String toString() {
    return 'DayCheckInOutState.failed(dayCheckInOutModel: $dayCheckInOutModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.dayCheckInOutModel, dayCheckInOutModel) ||
                other.dayCheckInOutModel == dayCheckInOutModel) &&
            const DeepCollectionEquality().equals(other.message, message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dayCheckInOutModel,
      const DeepCollectionEquality().hash(message));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) loading,
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) content,
    required TResult Function(DayCheckInOutModel dayCheckInOutModel) success,
    required TResult Function(
            DayCheckInOutModel dayCheckInOutModel, dynamic message)
        failed,
  }) {
    return failed(dayCheckInOutModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? loading,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? content,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel)? success,
    TResult? Function(DayCheckInOutModel dayCheckInOutModel, dynamic message)?
        failed,
  }) {
    return failed?.call(dayCheckInOutModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? loading,
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? content,
    TResult Function(DayCheckInOutModel dayCheckInOutModel)? success,
    TResult Function(DayCheckInOutModel dayCheckInOutModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(dayCheckInOutModel, message);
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

abstract class _Failed implements DayCheckInOutState {
  const factory _Failed(
          final DayCheckInOutModel dayCheckInOutModel, final dynamic message) =
      _$FailedImpl;

  @override
  DayCheckInOutModel get dayCheckInOutModel;
  dynamic get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
