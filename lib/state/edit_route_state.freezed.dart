// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_route_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EditRouteState {
  EditRouteModel get editRouteModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(EditRouteModel editRouteModel) loading,
    required TResult Function(EditRouteModel editRouteModel) content,
    required TResult Function(EditRouteModel editRouteModel, String? message)
        success,
    required TResult Function(EditRouteModel editRouteModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(EditRouteModel editRouteModel)? loading,
    TResult? Function(EditRouteModel editRouteModel)? content,
    TResult? Function(EditRouteModel editRouteModel, String? message)? success,
    TResult? Function(EditRouteModel editRouteModel, String message)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(EditRouteModel editRouteModel)? loading,
    TResult Function(EditRouteModel editRouteModel)? content,
    TResult Function(EditRouteModel editRouteModel, String? message)? success,
    TResult Function(EditRouteModel editRouteModel, String message)? failed,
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
  $EditRouteStateCopyWith<EditRouteState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditRouteStateCopyWith<$Res> {
  factory $EditRouteStateCopyWith(
          EditRouteState value, $Res Function(EditRouteState) then) =
      _$EditRouteStateCopyWithImpl<$Res, EditRouteState>;
  @useResult
  $Res call({EditRouteModel editRouteModel});

  $EditRouteModelCopyWith<$Res> get editRouteModel;
}

/// @nodoc
class _$EditRouteStateCopyWithImpl<$Res, $Val extends EditRouteState>
    implements $EditRouteStateCopyWith<$Res> {
  _$EditRouteStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? editRouteModel = null,
  }) {
    return _then(_value.copyWith(
      editRouteModel: null == editRouteModel
          ? _value.editRouteModel
          : editRouteModel // ignore: cast_nullable_to_non_nullable
              as EditRouteModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $EditRouteModelCopyWith<$Res> get editRouteModel {
    return $EditRouteModelCopyWith<$Res>(_value.editRouteModel, (value) {
      return _then(_value.copyWith(editRouteModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $EditRouteStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({EditRouteModel editRouteModel});

  @override
  $EditRouteModelCopyWith<$Res> get editRouteModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$EditRouteStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? editRouteModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == editRouteModel
          ? _value.editRouteModel
          : editRouteModel // ignore: cast_nullable_to_non_nullable
              as EditRouteModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.editRouteModel);

  @override
  final EditRouteModel editRouteModel;

  @override
  String toString() {
    return 'EditRouteState.loading(editRouteModel: $editRouteModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.editRouteModel, editRouteModel) ||
                other.editRouteModel == editRouteModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, editRouteModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(EditRouteModel editRouteModel) loading,
    required TResult Function(EditRouteModel editRouteModel) content,
    required TResult Function(EditRouteModel editRouteModel, String? message)
        success,
    required TResult Function(EditRouteModel editRouteModel, String message)
        failed,
  }) {
    return loading(editRouteModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(EditRouteModel editRouteModel)? loading,
    TResult? Function(EditRouteModel editRouteModel)? content,
    TResult? Function(EditRouteModel editRouteModel, String? message)? success,
    TResult? Function(EditRouteModel editRouteModel, String message)? failed,
  }) {
    return loading?.call(editRouteModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(EditRouteModel editRouteModel)? loading,
    TResult Function(EditRouteModel editRouteModel)? content,
    TResult Function(EditRouteModel editRouteModel, String? message)? success,
    TResult Function(EditRouteModel editRouteModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(editRouteModel);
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

abstract class _Loading implements EditRouteState {
  const factory _Loading(final EditRouteModel editRouteModel) = _$LoadingImpl;

  @override
  EditRouteModel get editRouteModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $EditRouteStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({EditRouteModel editRouteModel});

  @override
  $EditRouteModelCopyWith<$Res> get editRouteModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$EditRouteStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? editRouteModel = null,
  }) {
    return _then(_$ContentImpl(
      null == editRouteModel
          ? _value.editRouteModel
          : editRouteModel // ignore: cast_nullable_to_non_nullable
              as EditRouteModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.editRouteModel);

  @override
  final EditRouteModel editRouteModel;

  @override
  String toString() {
    return 'EditRouteState.content(editRouteModel: $editRouteModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.editRouteModel, editRouteModel) ||
                other.editRouteModel == editRouteModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, editRouteModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(EditRouteModel editRouteModel) loading,
    required TResult Function(EditRouteModel editRouteModel) content,
    required TResult Function(EditRouteModel editRouteModel, String? message)
        success,
    required TResult Function(EditRouteModel editRouteModel, String message)
        failed,
  }) {
    return content(editRouteModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(EditRouteModel editRouteModel)? loading,
    TResult? Function(EditRouteModel editRouteModel)? content,
    TResult? Function(EditRouteModel editRouteModel, String? message)? success,
    TResult? Function(EditRouteModel editRouteModel, String message)? failed,
  }) {
    return content?.call(editRouteModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(EditRouteModel editRouteModel)? loading,
    TResult Function(EditRouteModel editRouteModel)? content,
    TResult Function(EditRouteModel editRouteModel, String? message)? success,
    TResult Function(EditRouteModel editRouteModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(editRouteModel);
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

abstract class _Content implements EditRouteState {
  const factory _Content(final EditRouteModel editRouteModel) = _$ContentImpl;

  @override
  EditRouteModel get editRouteModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $EditRouteStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({EditRouteModel editRouteModel, String? message});

  @override
  $EditRouteModelCopyWith<$Res> get editRouteModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$EditRouteStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? editRouteModel = null,
    Object? message = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == editRouteModel
          ? _value.editRouteModel
          : editRouteModel // ignore: cast_nullable_to_non_nullable
              as EditRouteModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.editRouteModel, this.message);

  @override
  final EditRouteModel editRouteModel;
  @override
  final String? message;

  @override
  String toString() {
    return 'EditRouteState.success(editRouteModel: $editRouteModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.editRouteModel, editRouteModel) ||
                other.editRouteModel == editRouteModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, editRouteModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(EditRouteModel editRouteModel) loading,
    required TResult Function(EditRouteModel editRouteModel) content,
    required TResult Function(EditRouteModel editRouteModel, String? message)
        success,
    required TResult Function(EditRouteModel editRouteModel, String message)
        failed,
  }) {
    return success(editRouteModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(EditRouteModel editRouteModel)? loading,
    TResult? Function(EditRouteModel editRouteModel)? content,
    TResult? Function(EditRouteModel editRouteModel, String? message)? success,
    TResult? Function(EditRouteModel editRouteModel, String message)? failed,
  }) {
    return success?.call(editRouteModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(EditRouteModel editRouteModel)? loading,
    TResult Function(EditRouteModel editRouteModel)? content,
    TResult Function(EditRouteModel editRouteModel, String? message)? success,
    TResult Function(EditRouteModel editRouteModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(editRouteModel, message);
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

abstract class _Success implements EditRouteState {
  const factory _Success(
          final EditRouteModel editRouteModel, final String? message) =
      _$SuccessImpl;

  @override
  EditRouteModel get editRouteModel;
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $EditRouteStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({EditRouteModel editRouteModel, String message});

  @override
  $EditRouteModelCopyWith<$Res> get editRouteModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$EditRouteStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? editRouteModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == editRouteModel
          ? _value.editRouteModel
          : editRouteModel // ignore: cast_nullable_to_non_nullable
              as EditRouteModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.editRouteModel, this.message);

  @override
  final EditRouteModel editRouteModel;
  @override
  final String message;

  @override
  String toString() {
    return 'EditRouteState.failed(editRouteModel: $editRouteModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.editRouteModel, editRouteModel) ||
                other.editRouteModel == editRouteModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, editRouteModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(EditRouteModel editRouteModel) loading,
    required TResult Function(EditRouteModel editRouteModel) content,
    required TResult Function(EditRouteModel editRouteModel, String? message)
        success,
    required TResult Function(EditRouteModel editRouteModel, String message)
        failed,
  }) {
    return failed(editRouteModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(EditRouteModel editRouteModel)? loading,
    TResult? Function(EditRouteModel editRouteModel)? content,
    TResult? Function(EditRouteModel editRouteModel, String? message)? success,
    TResult? Function(EditRouteModel editRouteModel, String message)? failed,
  }) {
    return failed?.call(editRouteModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(EditRouteModel editRouteModel)? loading,
    TResult Function(EditRouteModel editRouteModel)? content,
    TResult Function(EditRouteModel editRouteModel, String? message)? success,
    TResult Function(EditRouteModel editRouteModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(editRouteModel, message);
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

abstract class _Failed implements EditRouteState {
  const factory _Failed(
      final EditRouteModel editRouteModel, final String message) = _$FailedImpl;

  @override
  EditRouteModel get editRouteModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
