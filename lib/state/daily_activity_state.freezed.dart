// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_activity_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DailyActivityState {
  DailyActivityModel get dailyActivityModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DailyActivityModel dailyActivityModel) loading,
    required TResult Function(DailyActivityModel dailyActivityModel) content,
    required TResult Function(DailyActivityModel dailyActivityModel) success,
    required TResult Function(
            DailyActivityModel dailyActivityModel, dynamic message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DailyActivityModel dailyActivityModel)? loading,
    TResult? Function(DailyActivityModel dailyActivityModel)? content,
    TResult? Function(DailyActivityModel dailyActivityModel)? success,
    TResult? Function(DailyActivityModel dailyActivityModel, dynamic message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DailyActivityModel dailyActivityModel)? loading,
    TResult Function(DailyActivityModel dailyActivityModel)? content,
    TResult Function(DailyActivityModel dailyActivityModel)? success,
    TResult Function(DailyActivityModel dailyActivityModel, dynamic message)?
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
  $DailyActivityStateCopyWith<DailyActivityState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyActivityStateCopyWith<$Res> {
  factory $DailyActivityStateCopyWith(
          DailyActivityState value, $Res Function(DailyActivityState) then) =
      _$DailyActivityStateCopyWithImpl<$Res, DailyActivityState>;
  @useResult
  $Res call({DailyActivityModel dailyActivityModel});

  $DailyActivityModelCopyWith<$Res> get dailyActivityModel;
}

/// @nodoc
class _$DailyActivityStateCopyWithImpl<$Res, $Val extends DailyActivityState>
    implements $DailyActivityStateCopyWith<$Res> {
  _$DailyActivityStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dailyActivityModel = null,
  }) {
    return _then(_value.copyWith(
      dailyActivityModel: null == dailyActivityModel
          ? _value.dailyActivityModel
          : dailyActivityModel // ignore: cast_nullable_to_non_nullable
              as DailyActivityModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DailyActivityModelCopyWith<$Res> get dailyActivityModel {
    return $DailyActivityModelCopyWith<$Res>(_value.dailyActivityModel,
        (value) {
      return _then(_value.copyWith(dailyActivityModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $DailyActivityStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DailyActivityModel dailyActivityModel});

  @override
  $DailyActivityModelCopyWith<$Res> get dailyActivityModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$DailyActivityStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dailyActivityModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == dailyActivityModel
          ? _value.dailyActivityModel
          : dailyActivityModel // ignore: cast_nullable_to_non_nullable
              as DailyActivityModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.dailyActivityModel);

  @override
  final DailyActivityModel dailyActivityModel;

  @override
  String toString() {
    return 'DailyActivityState.loading(dailyActivityModel: $dailyActivityModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.dailyActivityModel, dailyActivityModel) ||
                other.dailyActivityModel == dailyActivityModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dailyActivityModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DailyActivityModel dailyActivityModel) loading,
    required TResult Function(DailyActivityModel dailyActivityModel) content,
    required TResult Function(DailyActivityModel dailyActivityModel) success,
    required TResult Function(
            DailyActivityModel dailyActivityModel, dynamic message)
        failed,
  }) {
    return loading(dailyActivityModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DailyActivityModel dailyActivityModel)? loading,
    TResult? Function(DailyActivityModel dailyActivityModel)? content,
    TResult? Function(DailyActivityModel dailyActivityModel)? success,
    TResult? Function(DailyActivityModel dailyActivityModel, dynamic message)?
        failed,
  }) {
    return loading?.call(dailyActivityModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DailyActivityModel dailyActivityModel)? loading,
    TResult Function(DailyActivityModel dailyActivityModel)? content,
    TResult Function(DailyActivityModel dailyActivityModel)? success,
    TResult Function(DailyActivityModel dailyActivityModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(dailyActivityModel);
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

abstract class _Loading implements DailyActivityState {
  const factory _Loading(final DailyActivityModel dailyActivityModel) =
      _$LoadingImpl;

  @override
  DailyActivityModel get dailyActivityModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $DailyActivityStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DailyActivityModel dailyActivityModel});

  @override
  $DailyActivityModelCopyWith<$Res> get dailyActivityModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$DailyActivityStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dailyActivityModel = null,
  }) {
    return _then(_$ContentImpl(
      null == dailyActivityModel
          ? _value.dailyActivityModel
          : dailyActivityModel // ignore: cast_nullable_to_non_nullable
              as DailyActivityModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.dailyActivityModel);

  @override
  final DailyActivityModel dailyActivityModel;

  @override
  String toString() {
    return 'DailyActivityState.content(dailyActivityModel: $dailyActivityModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.dailyActivityModel, dailyActivityModel) ||
                other.dailyActivityModel == dailyActivityModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dailyActivityModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DailyActivityModel dailyActivityModel) loading,
    required TResult Function(DailyActivityModel dailyActivityModel) content,
    required TResult Function(DailyActivityModel dailyActivityModel) success,
    required TResult Function(
            DailyActivityModel dailyActivityModel, dynamic message)
        failed,
  }) {
    return content(dailyActivityModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DailyActivityModel dailyActivityModel)? loading,
    TResult? Function(DailyActivityModel dailyActivityModel)? content,
    TResult? Function(DailyActivityModel dailyActivityModel)? success,
    TResult? Function(DailyActivityModel dailyActivityModel, dynamic message)?
        failed,
  }) {
    return content?.call(dailyActivityModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DailyActivityModel dailyActivityModel)? loading,
    TResult Function(DailyActivityModel dailyActivityModel)? content,
    TResult Function(DailyActivityModel dailyActivityModel)? success,
    TResult Function(DailyActivityModel dailyActivityModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(dailyActivityModel);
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

abstract class _Content implements DailyActivityState {
  const factory _Content(final DailyActivityModel dailyActivityModel) =
      _$ContentImpl;

  @override
  DailyActivityModel get dailyActivityModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $DailyActivityStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DailyActivityModel dailyActivityModel});

  @override
  $DailyActivityModelCopyWith<$Res> get dailyActivityModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$DailyActivityStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dailyActivityModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == dailyActivityModel
          ? _value.dailyActivityModel
          : dailyActivityModel // ignore: cast_nullable_to_non_nullable
              as DailyActivityModel,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.dailyActivityModel);

  @override
  final DailyActivityModel dailyActivityModel;

  @override
  String toString() {
    return 'DailyActivityState.success(dailyActivityModel: $dailyActivityModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.dailyActivityModel, dailyActivityModel) ||
                other.dailyActivityModel == dailyActivityModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dailyActivityModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DailyActivityModel dailyActivityModel) loading,
    required TResult Function(DailyActivityModel dailyActivityModel) content,
    required TResult Function(DailyActivityModel dailyActivityModel) success,
    required TResult Function(
            DailyActivityModel dailyActivityModel, dynamic message)
        failed,
  }) {
    return success(dailyActivityModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DailyActivityModel dailyActivityModel)? loading,
    TResult? Function(DailyActivityModel dailyActivityModel)? content,
    TResult? Function(DailyActivityModel dailyActivityModel)? success,
    TResult? Function(DailyActivityModel dailyActivityModel, dynamic message)?
        failed,
  }) {
    return success?.call(dailyActivityModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DailyActivityModel dailyActivityModel)? loading,
    TResult Function(DailyActivityModel dailyActivityModel)? content,
    TResult Function(DailyActivityModel dailyActivityModel)? success,
    TResult Function(DailyActivityModel dailyActivityModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(dailyActivityModel);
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

abstract class _Success implements DailyActivityState {
  const factory _Success(final DailyActivityModel dailyActivityModel) =
      _$SuccessImpl;

  @override
  DailyActivityModel get dailyActivityModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $DailyActivityStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DailyActivityModel dailyActivityModel, dynamic message});

  @override
  $DailyActivityModelCopyWith<$Res> get dailyActivityModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$DailyActivityStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dailyActivityModel = null,
    Object? message = freezed,
  }) {
    return _then(_$FailedImpl(
      null == dailyActivityModel
          ? _value.dailyActivityModel
          : dailyActivityModel // ignore: cast_nullable_to_non_nullable
              as DailyActivityModel,
      freezed == message ? _value.message! : message,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.dailyActivityModel, this.message);

  @override
  final DailyActivityModel dailyActivityModel;
  @override
  final dynamic message;

  @override
  String toString() {
    return 'DailyActivityState.failed(dailyActivityModel: $dailyActivityModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.dailyActivityModel, dailyActivityModel) ||
                other.dailyActivityModel == dailyActivityModel) &&
            const DeepCollectionEquality().equals(other.message, message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dailyActivityModel,
      const DeepCollectionEquality().hash(message));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DailyActivityModel dailyActivityModel) loading,
    required TResult Function(DailyActivityModel dailyActivityModel) content,
    required TResult Function(DailyActivityModel dailyActivityModel) success,
    required TResult Function(
            DailyActivityModel dailyActivityModel, dynamic message)
        failed,
  }) {
    return failed(dailyActivityModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DailyActivityModel dailyActivityModel)? loading,
    TResult? Function(DailyActivityModel dailyActivityModel)? content,
    TResult? Function(DailyActivityModel dailyActivityModel)? success,
    TResult? Function(DailyActivityModel dailyActivityModel, dynamic message)?
        failed,
  }) {
    return failed?.call(dailyActivityModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DailyActivityModel dailyActivityModel)? loading,
    TResult Function(DailyActivityModel dailyActivityModel)? content,
    TResult Function(DailyActivityModel dailyActivityModel)? success,
    TResult Function(DailyActivityModel dailyActivityModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(dailyActivityModel, message);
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

abstract class _Failed implements DailyActivityState {
  const factory _Failed(
          final DailyActivityModel dailyActivityModel, final dynamic message) =
      _$FailedImpl;

  @override
  DailyActivityModel get dailyActivityModel;
  dynamic get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
