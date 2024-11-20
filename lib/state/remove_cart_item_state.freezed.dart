// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remove_cart_item_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$RemoveCartItemState {
  RemoveCartItemModel get removeCartItemModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(RemoveCartItemModel removeCartItemModel) loading,
    required TResult Function(RemoveCartItemModel removeCartItemModel) content,
    required TResult Function(
            RemoveCartItemModel removeCartItemModel, String? message)
        success,
    required TResult Function(
            RemoveCartItemModel removeCartItemModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(RemoveCartItemModel removeCartItemModel)? loading,
    TResult? Function(RemoveCartItemModel removeCartItemModel)? content,
    TResult? Function(RemoveCartItemModel removeCartItemModel, String? message)?
        success,
    TResult? Function(RemoveCartItemModel removeCartItemModel, String message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(RemoveCartItemModel removeCartItemModel)? loading,
    TResult Function(RemoveCartItemModel removeCartItemModel)? content,
    TResult Function(RemoveCartItemModel removeCartItemModel, String? message)?
        success,
    TResult Function(RemoveCartItemModel removeCartItemModel, String message)?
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
  $RemoveCartItemStateCopyWith<RemoveCartItemState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RemoveCartItemStateCopyWith<$Res> {
  factory $RemoveCartItemStateCopyWith(
          RemoveCartItemState value, $Res Function(RemoveCartItemState) then) =
      _$RemoveCartItemStateCopyWithImpl<$Res, RemoveCartItemState>;
  @useResult
  $Res call({RemoveCartItemModel removeCartItemModel});

  $RemoveCartItemModelCopyWith<$Res> get removeCartItemModel;
}

/// @nodoc
class _$RemoveCartItemStateCopyWithImpl<$Res, $Val extends RemoveCartItemState>
    implements $RemoveCartItemStateCopyWith<$Res> {
  _$RemoveCartItemStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removeCartItemModel = null,
  }) {
    return _then(_value.copyWith(
      removeCartItemModel: null == removeCartItemModel
          ? _value.removeCartItemModel
          : removeCartItemModel // ignore: cast_nullable_to_non_nullable
              as RemoveCartItemModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $RemoveCartItemModelCopyWith<$Res> get removeCartItemModel {
    return $RemoveCartItemModelCopyWith<$Res>(_value.removeCartItemModel,
        (value) {
      return _then(_value.copyWith(removeCartItemModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $RemoveCartItemStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({RemoveCartItemModel removeCartItemModel});

  @override
  $RemoveCartItemModelCopyWith<$Res> get removeCartItemModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$RemoveCartItemStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removeCartItemModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == removeCartItemModel
          ? _value.removeCartItemModel
          : removeCartItemModel // ignore: cast_nullable_to_non_nullable
              as RemoveCartItemModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.removeCartItemModel);

  @override
  final RemoveCartItemModel removeCartItemModel;

  @override
  String toString() {
    return 'RemoveCartItemState.loading(removeCartItemModel: $removeCartItemModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.removeCartItemModel, removeCartItemModel) ||
                other.removeCartItemModel == removeCartItemModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, removeCartItemModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(RemoveCartItemModel removeCartItemModel) loading,
    required TResult Function(RemoveCartItemModel removeCartItemModel) content,
    required TResult Function(
            RemoveCartItemModel removeCartItemModel, String? message)
        success,
    required TResult Function(
            RemoveCartItemModel removeCartItemModel, String message)
        failed,
  }) {
    return loading(removeCartItemModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(RemoveCartItemModel removeCartItemModel)? loading,
    TResult? Function(RemoveCartItemModel removeCartItemModel)? content,
    TResult? Function(RemoveCartItemModel removeCartItemModel, String? message)?
        success,
    TResult? Function(RemoveCartItemModel removeCartItemModel, String message)?
        failed,
  }) {
    return loading?.call(removeCartItemModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(RemoveCartItemModel removeCartItemModel)? loading,
    TResult Function(RemoveCartItemModel removeCartItemModel)? content,
    TResult Function(RemoveCartItemModel removeCartItemModel, String? message)?
        success,
    TResult Function(RemoveCartItemModel removeCartItemModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(removeCartItemModel);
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

abstract class _Loading implements RemoveCartItemState {
  const factory _Loading(final RemoveCartItemModel removeCartItemModel) =
      _$LoadingImpl;

  @override
  RemoveCartItemModel get removeCartItemModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $RemoveCartItemStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({RemoveCartItemModel removeCartItemModel});

  @override
  $RemoveCartItemModelCopyWith<$Res> get removeCartItemModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$RemoveCartItemStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removeCartItemModel = null,
  }) {
    return _then(_$ContentImpl(
      null == removeCartItemModel
          ? _value.removeCartItemModel
          : removeCartItemModel // ignore: cast_nullable_to_non_nullable
              as RemoveCartItemModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.removeCartItemModel);

  @override
  final RemoveCartItemModel removeCartItemModel;

  @override
  String toString() {
    return 'RemoveCartItemState.content(removeCartItemModel: $removeCartItemModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.removeCartItemModel, removeCartItemModel) ||
                other.removeCartItemModel == removeCartItemModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, removeCartItemModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(RemoveCartItemModel removeCartItemModel) loading,
    required TResult Function(RemoveCartItemModel removeCartItemModel) content,
    required TResult Function(
            RemoveCartItemModel removeCartItemModel, String? message)
        success,
    required TResult Function(
            RemoveCartItemModel removeCartItemModel, String message)
        failed,
  }) {
    return content(removeCartItemModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(RemoveCartItemModel removeCartItemModel)? loading,
    TResult? Function(RemoveCartItemModel removeCartItemModel)? content,
    TResult? Function(RemoveCartItemModel removeCartItemModel, String? message)?
        success,
    TResult? Function(RemoveCartItemModel removeCartItemModel, String message)?
        failed,
  }) {
    return content?.call(removeCartItemModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(RemoveCartItemModel removeCartItemModel)? loading,
    TResult Function(RemoveCartItemModel removeCartItemModel)? content,
    TResult Function(RemoveCartItemModel removeCartItemModel, String? message)?
        success,
    TResult Function(RemoveCartItemModel removeCartItemModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(removeCartItemModel);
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

abstract class _Content implements RemoveCartItemState {
  const factory _Content(final RemoveCartItemModel removeCartItemModel) =
      _$ContentImpl;

  @override
  RemoveCartItemModel get removeCartItemModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $RemoveCartItemStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({RemoveCartItemModel removeCartItemModel, String? message});

  @override
  $RemoveCartItemModelCopyWith<$Res> get removeCartItemModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$RemoveCartItemStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removeCartItemModel = null,
    Object? message = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == removeCartItemModel
          ? _value.removeCartItemModel
          : removeCartItemModel // ignore: cast_nullable_to_non_nullable
              as RemoveCartItemModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.removeCartItemModel, this.message);

  @override
  final RemoveCartItemModel removeCartItemModel;
  @override
  final String? message;

  @override
  String toString() {
    return 'RemoveCartItemState.success(removeCartItemModel: $removeCartItemModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.removeCartItemModel, removeCartItemModel) ||
                other.removeCartItemModel == removeCartItemModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, removeCartItemModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(RemoveCartItemModel removeCartItemModel) loading,
    required TResult Function(RemoveCartItemModel removeCartItemModel) content,
    required TResult Function(
            RemoveCartItemModel removeCartItemModel, String? message)
        success,
    required TResult Function(
            RemoveCartItemModel removeCartItemModel, String message)
        failed,
  }) {
    return success(removeCartItemModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(RemoveCartItemModel removeCartItemModel)? loading,
    TResult? Function(RemoveCartItemModel removeCartItemModel)? content,
    TResult? Function(RemoveCartItemModel removeCartItemModel, String? message)?
        success,
    TResult? Function(RemoveCartItemModel removeCartItemModel, String message)?
        failed,
  }) {
    return success?.call(removeCartItemModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(RemoveCartItemModel removeCartItemModel)? loading,
    TResult Function(RemoveCartItemModel removeCartItemModel)? content,
    TResult Function(RemoveCartItemModel removeCartItemModel, String? message)?
        success,
    TResult Function(RemoveCartItemModel removeCartItemModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(removeCartItemModel, message);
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

abstract class _Success implements RemoveCartItemState {
  const factory _Success(final RemoveCartItemModel removeCartItemModel,
      final String? message) = _$SuccessImpl;

  @override
  RemoveCartItemModel get removeCartItemModel;
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $RemoveCartItemStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({RemoveCartItemModel removeCartItemModel, String message});

  @override
  $RemoveCartItemModelCopyWith<$Res> get removeCartItemModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$RemoveCartItemStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removeCartItemModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == removeCartItemModel
          ? _value.removeCartItemModel
          : removeCartItemModel // ignore: cast_nullable_to_non_nullable
              as RemoveCartItemModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.removeCartItemModel, this.message);

  @override
  final RemoveCartItemModel removeCartItemModel;
  @override
  final String message;

  @override
  String toString() {
    return 'RemoveCartItemState.failed(removeCartItemModel: $removeCartItemModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.removeCartItemModel, removeCartItemModel) ||
                other.removeCartItemModel == removeCartItemModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, removeCartItemModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(RemoveCartItemModel removeCartItemModel) loading,
    required TResult Function(RemoveCartItemModel removeCartItemModel) content,
    required TResult Function(
            RemoveCartItemModel removeCartItemModel, String? message)
        success,
    required TResult Function(
            RemoveCartItemModel removeCartItemModel, String message)
        failed,
  }) {
    return failed(removeCartItemModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(RemoveCartItemModel removeCartItemModel)? loading,
    TResult? Function(RemoveCartItemModel removeCartItemModel)? content,
    TResult? Function(RemoveCartItemModel removeCartItemModel, String? message)?
        success,
    TResult? Function(RemoveCartItemModel removeCartItemModel, String message)?
        failed,
  }) {
    return failed?.call(removeCartItemModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(RemoveCartItemModel removeCartItemModel)? loading,
    TResult Function(RemoveCartItemModel removeCartItemModel)? content,
    TResult Function(RemoveCartItemModel removeCartItemModel, String? message)?
        success,
    TResult Function(RemoveCartItemModel removeCartItemModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(removeCartItemModel, message);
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

abstract class _Failed implements RemoveCartItemState {
  const factory _Failed(
          final RemoveCartItemModel removeCartItemModel, final String message) =
      _$FailedImpl;

  @override
  RemoveCartItemModel get removeCartItemModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
