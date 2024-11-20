// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'approve_route_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ApproveRouteState {
  ApproveRouteModel get approveRouteModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ApproveRouteModel approveRouteModel) loading,
    required TResult Function(ApproveRouteModel approveRouteModel) content,
    required TResult Function(
            ApproveRouteModel approveRouteModel, String? message)
        success,
    required TResult Function(
            ApproveRouteModel approveRouteModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ApproveRouteModel approveRouteModel)? loading,
    TResult? Function(ApproveRouteModel approveRouteModel)? content,
    TResult? Function(ApproveRouteModel approveRouteModel, String? message)?
        success,
    TResult? Function(ApproveRouteModel approveRouteModel, String message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ApproveRouteModel approveRouteModel)? loading,
    TResult Function(ApproveRouteModel approveRouteModel)? content,
    TResult Function(ApproveRouteModel approveRouteModel, String? message)?
        success,
    TResult Function(ApproveRouteModel approveRouteModel, String message)?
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
  $ApproveRouteStateCopyWith<ApproveRouteState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApproveRouteStateCopyWith<$Res> {
  factory $ApproveRouteStateCopyWith(
          ApproveRouteState value, $Res Function(ApproveRouteState) then) =
      _$ApproveRouteStateCopyWithImpl<$Res, ApproveRouteState>;
  @useResult
  $Res call({ApproveRouteModel approveRouteModel});

  $ApproveRouteModelCopyWith<$Res> get approveRouteModel;
}

/// @nodoc
class _$ApproveRouteStateCopyWithImpl<$Res, $Val extends ApproveRouteState>
    implements $ApproveRouteStateCopyWith<$Res> {
  _$ApproveRouteStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? approveRouteModel = null,
  }) {
    return _then(_value.copyWith(
      approveRouteModel: null == approveRouteModel
          ? _value.approveRouteModel
          : approveRouteModel // ignore: cast_nullable_to_non_nullable
              as ApproveRouteModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ApproveRouteModelCopyWith<$Res> get approveRouteModel {
    return $ApproveRouteModelCopyWith<$Res>(_value.approveRouteModel, (value) {
      return _then(_value.copyWith(approveRouteModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $ApproveRouteStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ApproveRouteModel approveRouteModel});

  @override
  $ApproveRouteModelCopyWith<$Res> get approveRouteModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$ApproveRouteStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? approveRouteModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == approveRouteModel
          ? _value.approveRouteModel
          : approveRouteModel // ignore: cast_nullable_to_non_nullable
              as ApproveRouteModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.approveRouteModel);

  @override
  final ApproveRouteModel approveRouteModel;

  @override
  String toString() {
    return 'ApproveRouteState.loading(approveRouteModel: $approveRouteModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.approveRouteModel, approveRouteModel) ||
                other.approveRouteModel == approveRouteModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, approveRouteModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ApproveRouteModel approveRouteModel) loading,
    required TResult Function(ApproveRouteModel approveRouteModel) content,
    required TResult Function(
            ApproveRouteModel approveRouteModel, String? message)
        success,
    required TResult Function(
            ApproveRouteModel approveRouteModel, String message)
        failed,
  }) {
    return loading(approveRouteModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ApproveRouteModel approveRouteModel)? loading,
    TResult? Function(ApproveRouteModel approveRouteModel)? content,
    TResult? Function(ApproveRouteModel approveRouteModel, String? message)?
        success,
    TResult? Function(ApproveRouteModel approveRouteModel, String message)?
        failed,
  }) {
    return loading?.call(approveRouteModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ApproveRouteModel approveRouteModel)? loading,
    TResult Function(ApproveRouteModel approveRouteModel)? content,
    TResult Function(ApproveRouteModel approveRouteModel, String? message)?
        success,
    TResult Function(ApproveRouteModel approveRouteModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(approveRouteModel);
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

abstract class _Loading implements ApproveRouteState {
  const factory _Loading(final ApproveRouteModel approveRouteModel) =
      _$LoadingImpl;

  @override
  ApproveRouteModel get approveRouteModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $ApproveRouteStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ApproveRouteModel approveRouteModel});

  @override
  $ApproveRouteModelCopyWith<$Res> get approveRouteModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$ApproveRouteStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? approveRouteModel = null,
  }) {
    return _then(_$ContentImpl(
      null == approveRouteModel
          ? _value.approveRouteModel
          : approveRouteModel // ignore: cast_nullable_to_non_nullable
              as ApproveRouteModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.approveRouteModel);

  @override
  final ApproveRouteModel approveRouteModel;

  @override
  String toString() {
    return 'ApproveRouteState.content(approveRouteModel: $approveRouteModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.approveRouteModel, approveRouteModel) ||
                other.approveRouteModel == approveRouteModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, approveRouteModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ApproveRouteModel approveRouteModel) loading,
    required TResult Function(ApproveRouteModel approveRouteModel) content,
    required TResult Function(
            ApproveRouteModel approveRouteModel, String? message)
        success,
    required TResult Function(
            ApproveRouteModel approveRouteModel, String message)
        failed,
  }) {
    return content(approveRouteModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ApproveRouteModel approveRouteModel)? loading,
    TResult? Function(ApproveRouteModel approveRouteModel)? content,
    TResult? Function(ApproveRouteModel approveRouteModel, String? message)?
        success,
    TResult? Function(ApproveRouteModel approveRouteModel, String message)?
        failed,
  }) {
    return content?.call(approveRouteModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ApproveRouteModel approveRouteModel)? loading,
    TResult Function(ApproveRouteModel approveRouteModel)? content,
    TResult Function(ApproveRouteModel approveRouteModel, String? message)?
        success,
    TResult Function(ApproveRouteModel approveRouteModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(approveRouteModel);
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

abstract class _Content implements ApproveRouteState {
  const factory _Content(final ApproveRouteModel approveRouteModel) =
      _$ContentImpl;

  @override
  ApproveRouteModel get approveRouteModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $ApproveRouteStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ApproveRouteModel approveRouteModel, String? message});

  @override
  $ApproveRouteModelCopyWith<$Res> get approveRouteModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$ApproveRouteStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? approveRouteModel = null,
    Object? message = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == approveRouteModel
          ? _value.approveRouteModel
          : approveRouteModel // ignore: cast_nullable_to_non_nullable
              as ApproveRouteModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.approveRouteModel, this.message);

  @override
  final ApproveRouteModel approveRouteModel;
  @override
  final String? message;

  @override
  String toString() {
    return 'ApproveRouteState.success(approveRouteModel: $approveRouteModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.approveRouteModel, approveRouteModel) ||
                other.approveRouteModel == approveRouteModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, approveRouteModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ApproveRouteModel approveRouteModel) loading,
    required TResult Function(ApproveRouteModel approveRouteModel) content,
    required TResult Function(
            ApproveRouteModel approveRouteModel, String? message)
        success,
    required TResult Function(
            ApproveRouteModel approveRouteModel, String message)
        failed,
  }) {
    return success(approveRouteModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ApproveRouteModel approveRouteModel)? loading,
    TResult? Function(ApproveRouteModel approveRouteModel)? content,
    TResult? Function(ApproveRouteModel approveRouteModel, String? message)?
        success,
    TResult? Function(ApproveRouteModel approveRouteModel, String message)?
        failed,
  }) {
    return success?.call(approveRouteModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ApproveRouteModel approveRouteModel)? loading,
    TResult Function(ApproveRouteModel approveRouteModel)? content,
    TResult Function(ApproveRouteModel approveRouteModel, String? message)?
        success,
    TResult Function(ApproveRouteModel approveRouteModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(approveRouteModel, message);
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

abstract class _Success implements ApproveRouteState {
  const factory _Success(
          final ApproveRouteModel approveRouteModel, final String? message) =
      _$SuccessImpl;

  @override
  ApproveRouteModel get approveRouteModel;
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $ApproveRouteStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ApproveRouteModel approveRouteModel, String message});

  @override
  $ApproveRouteModelCopyWith<$Res> get approveRouteModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$ApproveRouteStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? approveRouteModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == approveRouteModel
          ? _value.approveRouteModel
          : approveRouteModel // ignore: cast_nullable_to_non_nullable
              as ApproveRouteModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.approveRouteModel, this.message);

  @override
  final ApproveRouteModel approveRouteModel;
  @override
  final String message;

  @override
  String toString() {
    return 'ApproveRouteState.failed(approveRouteModel: $approveRouteModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.approveRouteModel, approveRouteModel) ||
                other.approveRouteModel == approveRouteModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, approveRouteModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(ApproveRouteModel approveRouteModel) loading,
    required TResult Function(ApproveRouteModel approveRouteModel) content,
    required TResult Function(
            ApproveRouteModel approveRouteModel, String? message)
        success,
    required TResult Function(
            ApproveRouteModel approveRouteModel, String message)
        failed,
  }) {
    return failed(approveRouteModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(ApproveRouteModel approveRouteModel)? loading,
    TResult? Function(ApproveRouteModel approveRouteModel)? content,
    TResult? Function(ApproveRouteModel approveRouteModel, String? message)?
        success,
    TResult? Function(ApproveRouteModel approveRouteModel, String message)?
        failed,
  }) {
    return failed?.call(approveRouteModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(ApproveRouteModel approveRouteModel)? loading,
    TResult Function(ApproveRouteModel approveRouteModel)? content,
    TResult Function(ApproveRouteModel approveRouteModel, String? message)?
        success,
    TResult Function(ApproveRouteModel approveRouteModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(approveRouteModel, message);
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

abstract class _Failed implements ApproveRouteState {
  const factory _Failed(
          final ApproveRouteModel approveRouteModel, final String message) =
      _$FailedImpl;

  @override
  ApproveRouteModel get approveRouteModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
