// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'removewishlist_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$RemoveWishlistState {
  RemoveWishlistModel get removeWishlistModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(RemoveWishlistModel removeWishlistModel) loading,
    required TResult Function(RemoveWishlistModel removeWishlistModel) content,
    required TResult Function(
            RemoveWishlistModel removeWishlistModel, String? message)
        success,
    required TResult Function(
            RemoveWishlistModel removeWishlistModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(RemoveWishlistModel removeWishlistModel)? loading,
    TResult? Function(RemoveWishlistModel removeWishlistModel)? content,
    TResult? Function(RemoveWishlistModel removeWishlistModel, String? message)?
        success,
    TResult? Function(RemoveWishlistModel removeWishlistModel, String message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(RemoveWishlistModel removeWishlistModel)? loading,
    TResult Function(RemoveWishlistModel removeWishlistModel)? content,
    TResult Function(RemoveWishlistModel removeWishlistModel, String? message)?
        success,
    TResult Function(RemoveWishlistModel removeWishlistModel, String message)?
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
  $RemoveWishlistStateCopyWith<RemoveWishlistState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RemoveWishlistStateCopyWith<$Res> {
  factory $RemoveWishlistStateCopyWith(
          RemoveWishlistState value, $Res Function(RemoveWishlistState) then) =
      _$RemoveWishlistStateCopyWithImpl<$Res, RemoveWishlistState>;
  @useResult
  $Res call({RemoveWishlistModel removeWishlistModel});

  $RemoveWishlistModelCopyWith<$Res> get removeWishlistModel;
}

/// @nodoc
class _$RemoveWishlistStateCopyWithImpl<$Res, $Val extends RemoveWishlistState>
    implements $RemoveWishlistStateCopyWith<$Res> {
  _$RemoveWishlistStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removeWishlistModel = null,
  }) {
    return _then(_value.copyWith(
      removeWishlistModel: null == removeWishlistModel
          ? _value.removeWishlistModel
          : removeWishlistModel // ignore: cast_nullable_to_non_nullable
              as RemoveWishlistModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $RemoveWishlistModelCopyWith<$Res> get removeWishlistModel {
    return $RemoveWishlistModelCopyWith<$Res>(_value.removeWishlistModel,
        (value) {
      return _then(_value.copyWith(removeWishlistModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $RemoveWishlistStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({RemoveWishlistModel removeWishlistModel});

  @override
  $RemoveWishlistModelCopyWith<$Res> get removeWishlistModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$RemoveWishlistStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removeWishlistModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == removeWishlistModel
          ? _value.removeWishlistModel
          : removeWishlistModel // ignore: cast_nullable_to_non_nullable
              as RemoveWishlistModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.removeWishlistModel);

  @override
  final RemoveWishlistModel removeWishlistModel;

  @override
  String toString() {
    return 'RemoveWishlistState.loading(removeWishlistModel: $removeWishlistModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.removeWishlistModel, removeWishlistModel) ||
                other.removeWishlistModel == removeWishlistModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, removeWishlistModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(RemoveWishlistModel removeWishlistModel) loading,
    required TResult Function(RemoveWishlistModel removeWishlistModel) content,
    required TResult Function(
            RemoveWishlistModel removeWishlistModel, String? message)
        success,
    required TResult Function(
            RemoveWishlistModel removeWishlistModel, String message)
        failed,
  }) {
    return loading(removeWishlistModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(RemoveWishlistModel removeWishlistModel)? loading,
    TResult? Function(RemoveWishlistModel removeWishlistModel)? content,
    TResult? Function(RemoveWishlistModel removeWishlistModel, String? message)?
        success,
    TResult? Function(RemoveWishlistModel removeWishlistModel, String message)?
        failed,
  }) {
    return loading?.call(removeWishlistModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(RemoveWishlistModel removeWishlistModel)? loading,
    TResult Function(RemoveWishlistModel removeWishlistModel)? content,
    TResult Function(RemoveWishlistModel removeWishlistModel, String? message)?
        success,
    TResult Function(RemoveWishlistModel removeWishlistModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(removeWishlistModel);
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

abstract class _Loading implements RemoveWishlistState {
  const factory _Loading(final RemoveWishlistModel removeWishlistModel) =
      _$LoadingImpl;

  @override
  RemoveWishlistModel get removeWishlistModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $RemoveWishlistStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({RemoveWishlistModel removeWishlistModel});

  @override
  $RemoveWishlistModelCopyWith<$Res> get removeWishlistModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$RemoveWishlistStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removeWishlistModel = null,
  }) {
    return _then(_$ContentImpl(
      null == removeWishlistModel
          ? _value.removeWishlistModel
          : removeWishlistModel // ignore: cast_nullable_to_non_nullable
              as RemoveWishlistModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.removeWishlistModel);

  @override
  final RemoveWishlistModel removeWishlistModel;

  @override
  String toString() {
    return 'RemoveWishlistState.content(removeWishlistModel: $removeWishlistModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.removeWishlistModel, removeWishlistModel) ||
                other.removeWishlistModel == removeWishlistModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, removeWishlistModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(RemoveWishlistModel removeWishlistModel) loading,
    required TResult Function(RemoveWishlistModel removeWishlistModel) content,
    required TResult Function(
            RemoveWishlistModel removeWishlistModel, String? message)
        success,
    required TResult Function(
            RemoveWishlistModel removeWishlistModel, String message)
        failed,
  }) {
    return content(removeWishlistModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(RemoveWishlistModel removeWishlistModel)? loading,
    TResult? Function(RemoveWishlistModel removeWishlistModel)? content,
    TResult? Function(RemoveWishlistModel removeWishlistModel, String? message)?
        success,
    TResult? Function(RemoveWishlistModel removeWishlistModel, String message)?
        failed,
  }) {
    return content?.call(removeWishlistModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(RemoveWishlistModel removeWishlistModel)? loading,
    TResult Function(RemoveWishlistModel removeWishlistModel)? content,
    TResult Function(RemoveWishlistModel removeWishlistModel, String? message)?
        success,
    TResult Function(RemoveWishlistModel removeWishlistModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(removeWishlistModel);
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

abstract class _Content implements RemoveWishlistState {
  const factory _Content(final RemoveWishlistModel removeWishlistModel) =
      _$ContentImpl;

  @override
  RemoveWishlistModel get removeWishlistModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $RemoveWishlistStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({RemoveWishlistModel removeWishlistModel, String? message});

  @override
  $RemoveWishlistModelCopyWith<$Res> get removeWishlistModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$RemoveWishlistStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removeWishlistModel = null,
    Object? message = freezed,
  }) {
    return _then(_$SuccessImpl(
      null == removeWishlistModel
          ? _value.removeWishlistModel
          : removeWishlistModel // ignore: cast_nullable_to_non_nullable
              as RemoveWishlistModel,
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.removeWishlistModel, this.message);

  @override
  final RemoveWishlistModel removeWishlistModel;
  @override
  final String? message;

  @override
  String toString() {
    return 'RemoveWishlistState.success(removeWishlistModel: $removeWishlistModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.removeWishlistModel, removeWishlistModel) ||
                other.removeWishlistModel == removeWishlistModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, removeWishlistModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(RemoveWishlistModel removeWishlistModel) loading,
    required TResult Function(RemoveWishlistModel removeWishlistModel) content,
    required TResult Function(
            RemoveWishlistModel removeWishlistModel, String? message)
        success,
    required TResult Function(
            RemoveWishlistModel removeWishlistModel, String message)
        failed,
  }) {
    return success(removeWishlistModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(RemoveWishlistModel removeWishlistModel)? loading,
    TResult? Function(RemoveWishlistModel removeWishlistModel)? content,
    TResult? Function(RemoveWishlistModel removeWishlistModel, String? message)?
        success,
    TResult? Function(RemoveWishlistModel removeWishlistModel, String message)?
        failed,
  }) {
    return success?.call(removeWishlistModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(RemoveWishlistModel removeWishlistModel)? loading,
    TResult Function(RemoveWishlistModel removeWishlistModel)? content,
    TResult Function(RemoveWishlistModel removeWishlistModel, String? message)?
        success,
    TResult Function(RemoveWishlistModel removeWishlistModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(removeWishlistModel, message);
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

abstract class _Success implements RemoveWishlistState {
  const factory _Success(final RemoveWishlistModel removeWishlistModel,
      final String? message) = _$SuccessImpl;

  @override
  RemoveWishlistModel get removeWishlistModel;
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $RemoveWishlistStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({RemoveWishlistModel removeWishlistModel, String message});

  @override
  $RemoveWishlistModelCopyWith<$Res> get removeWishlistModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$RemoveWishlistStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removeWishlistModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == removeWishlistModel
          ? _value.removeWishlistModel
          : removeWishlistModel // ignore: cast_nullable_to_non_nullable
              as RemoveWishlistModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.removeWishlistModel, this.message);

  @override
  final RemoveWishlistModel removeWishlistModel;
  @override
  final String message;

  @override
  String toString() {
    return 'RemoveWishlistState.failed(removeWishlistModel: $removeWishlistModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.removeWishlistModel, removeWishlistModel) ||
                other.removeWishlistModel == removeWishlistModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, removeWishlistModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(RemoveWishlistModel removeWishlistModel) loading,
    required TResult Function(RemoveWishlistModel removeWishlistModel) content,
    required TResult Function(
            RemoveWishlistModel removeWishlistModel, String? message)
        success,
    required TResult Function(
            RemoveWishlistModel removeWishlistModel, String message)
        failed,
  }) {
    return failed(removeWishlistModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(RemoveWishlistModel removeWishlistModel)? loading,
    TResult? Function(RemoveWishlistModel removeWishlistModel)? content,
    TResult? Function(RemoveWishlistModel removeWishlistModel, String? message)?
        success,
    TResult? Function(RemoveWishlistModel removeWishlistModel, String message)?
        failed,
  }) {
    return failed?.call(removeWishlistModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(RemoveWishlistModel removeWishlistModel)? loading,
    TResult Function(RemoveWishlistModel removeWishlistModel)? content,
    TResult Function(RemoveWishlistModel removeWishlistModel, String? message)?
        success,
    TResult Function(RemoveWishlistModel removeWishlistModel, String message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(removeWishlistModel, message);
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

abstract class _Failed implements RemoveWishlistState {
  const factory _Failed(
          final RemoveWishlistModel removeWishlistModel, final String message) =
      _$FailedImpl;

  @override
  RemoveWishlistModel get removeWishlistModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
