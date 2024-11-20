// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'homepage_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HomepageState {
  DashboardModel get dashboardModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DashboardModel dashboardModel) loading,
    required TResult Function(DashboardModel dashboardModel) content,
    required TResult Function(DashboardModel dashboardModel) success,
    required TResult Function(DashboardModel dashboardModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DashboardModel dashboardModel)? loading,
    TResult? Function(DashboardModel dashboardModel)? content,
    TResult? Function(DashboardModel dashboardModel)? success,
    TResult? Function(DashboardModel dashboardModel, String message)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DashboardModel dashboardModel)? loading,
    TResult Function(DashboardModel dashboardModel)? content,
    TResult Function(DashboardModel dashboardModel)? success,
    TResult Function(DashboardModel dashboardModel, String message)? failed,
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
  $HomepageStateCopyWith<HomepageState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomepageStateCopyWith<$Res> {
  factory $HomepageStateCopyWith(
          HomepageState value, $Res Function(HomepageState) then) =
      _$HomepageStateCopyWithImpl<$Res, HomepageState>;
  @useResult
  $Res call({DashboardModel dashboardModel});

  $DashboardModelCopyWith<$Res> get dashboardModel;
}

/// @nodoc
class _$HomepageStateCopyWithImpl<$Res, $Val extends HomepageState>
    implements $HomepageStateCopyWith<$Res> {
  _$HomepageStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dashboardModel = null,
  }) {
    return _then(_value.copyWith(
      dashboardModel: null == dashboardModel
          ? _value.dashboardModel
          : dashboardModel // ignore: cast_nullable_to_non_nullable
              as DashboardModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DashboardModelCopyWith<$Res> get dashboardModel {
    return $DashboardModelCopyWith<$Res>(_value.dashboardModel, (value) {
      return _then(_value.copyWith(dashboardModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $HomepageStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DashboardModel dashboardModel});

  @override
  $DashboardModelCopyWith<$Res> get dashboardModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$HomepageStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dashboardModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == dashboardModel
          ? _value.dashboardModel
          : dashboardModel // ignore: cast_nullable_to_non_nullable
              as DashboardModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.dashboardModel);

  @override
  final DashboardModel dashboardModel;

  @override
  String toString() {
    return 'HomepageState.loading(dashboardModel: $dashboardModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.dashboardModel, dashboardModel) ||
                other.dashboardModel == dashboardModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dashboardModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DashboardModel dashboardModel) loading,
    required TResult Function(DashboardModel dashboardModel) content,
    required TResult Function(DashboardModel dashboardModel) success,
    required TResult Function(DashboardModel dashboardModel, String message)
        failed,
  }) {
    return loading(dashboardModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DashboardModel dashboardModel)? loading,
    TResult? Function(DashboardModel dashboardModel)? content,
    TResult? Function(DashboardModel dashboardModel)? success,
    TResult? Function(DashboardModel dashboardModel, String message)? failed,
  }) {
    return loading?.call(dashboardModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DashboardModel dashboardModel)? loading,
    TResult Function(DashboardModel dashboardModel)? content,
    TResult Function(DashboardModel dashboardModel)? success,
    TResult Function(DashboardModel dashboardModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(dashboardModel);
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

abstract class _Loading implements HomepageState {
  const factory _Loading(final DashboardModel dashboardModel) = _$LoadingImpl;

  @override
  DashboardModel get dashboardModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $HomepageStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DashboardModel dashboardModel});

  @override
  $DashboardModelCopyWith<$Res> get dashboardModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$HomepageStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dashboardModel = null,
  }) {
    return _then(_$ContentImpl(
      null == dashboardModel
          ? _value.dashboardModel
          : dashboardModel // ignore: cast_nullable_to_non_nullable
              as DashboardModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.dashboardModel);

  @override
  final DashboardModel dashboardModel;

  @override
  String toString() {
    return 'HomepageState.content(dashboardModel: $dashboardModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.dashboardModel, dashboardModel) ||
                other.dashboardModel == dashboardModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dashboardModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DashboardModel dashboardModel) loading,
    required TResult Function(DashboardModel dashboardModel) content,
    required TResult Function(DashboardModel dashboardModel) success,
    required TResult Function(DashboardModel dashboardModel, String message)
        failed,
  }) {
    return content(dashboardModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DashboardModel dashboardModel)? loading,
    TResult? Function(DashboardModel dashboardModel)? content,
    TResult? Function(DashboardModel dashboardModel)? success,
    TResult? Function(DashboardModel dashboardModel, String message)? failed,
  }) {
    return content?.call(dashboardModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DashboardModel dashboardModel)? loading,
    TResult Function(DashboardModel dashboardModel)? content,
    TResult Function(DashboardModel dashboardModel)? success,
    TResult Function(DashboardModel dashboardModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(dashboardModel);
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

abstract class _Content implements HomepageState {
  const factory _Content(final DashboardModel dashboardModel) = _$ContentImpl;

  @override
  DashboardModel get dashboardModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $HomepageStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DashboardModel dashboardModel});

  @override
  $DashboardModelCopyWith<$Res> get dashboardModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$HomepageStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dashboardModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == dashboardModel
          ? _value.dashboardModel
          : dashboardModel // ignore: cast_nullable_to_non_nullable
              as DashboardModel,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.dashboardModel);

  @override
  final DashboardModel dashboardModel;

  @override
  String toString() {
    return 'HomepageState.success(dashboardModel: $dashboardModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.dashboardModel, dashboardModel) ||
                other.dashboardModel == dashboardModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dashboardModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DashboardModel dashboardModel) loading,
    required TResult Function(DashboardModel dashboardModel) content,
    required TResult Function(DashboardModel dashboardModel) success,
    required TResult Function(DashboardModel dashboardModel, String message)
        failed,
  }) {
    return success(dashboardModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DashboardModel dashboardModel)? loading,
    TResult? Function(DashboardModel dashboardModel)? content,
    TResult? Function(DashboardModel dashboardModel)? success,
    TResult? Function(DashboardModel dashboardModel, String message)? failed,
  }) {
    return success?.call(dashboardModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DashboardModel dashboardModel)? loading,
    TResult Function(DashboardModel dashboardModel)? content,
    TResult Function(DashboardModel dashboardModel)? success,
    TResult Function(DashboardModel dashboardModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(dashboardModel);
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

abstract class _Success implements HomepageState {
  const factory _Success(final DashboardModel dashboardModel) = _$SuccessImpl;

  @override
  DashboardModel get dashboardModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $HomepageStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DashboardModel dashboardModel, String message});

  @override
  $DashboardModelCopyWith<$Res> get dashboardModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$HomepageStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dashboardModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == dashboardModel
          ? _value.dashboardModel
          : dashboardModel // ignore: cast_nullable_to_non_nullable
              as DashboardModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.dashboardModel, this.message);

  @override
  final DashboardModel dashboardModel;
  @override
  final String message;

  @override
  String toString() {
    return 'HomepageState.failed(dashboardModel: $dashboardModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.dashboardModel, dashboardModel) ||
                other.dashboardModel == dashboardModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, dashboardModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DashboardModel dashboardModel) loading,
    required TResult Function(DashboardModel dashboardModel) content,
    required TResult Function(DashboardModel dashboardModel) success,
    required TResult Function(DashboardModel dashboardModel, String message)
        failed,
  }) {
    return failed(dashboardModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DashboardModel dashboardModel)? loading,
    TResult? Function(DashboardModel dashboardModel)? content,
    TResult? Function(DashboardModel dashboardModel)? success,
    TResult? Function(DashboardModel dashboardModel, String message)? failed,
  }) {
    return failed?.call(dashboardModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DashboardModel dashboardModel)? loading,
    TResult Function(DashboardModel dashboardModel)? content,
    TResult Function(DashboardModel dashboardModel)? success,
    TResult Function(DashboardModel dashboardModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(dashboardModel, message);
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

abstract class _Failed implements HomepageState {
  const factory _Failed(
      final DashboardModel dashboardModel, final String message) = _$FailedImpl;

  @override
  DashboardModel get dashboardModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
