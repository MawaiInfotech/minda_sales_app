// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_count_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CartCountState {
  CartCountModel get cartCountModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(CartCountModel cartCountModel) loading,
    required TResult Function(CartCountModel cartCountModel) content,
    required TResult Function(CartCountModel cartCountModel) success,
    required TResult Function(CartCountModel cartCountModel, String message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(CartCountModel cartCountModel)? loading,
    TResult? Function(CartCountModel cartCountModel)? content,
    TResult? Function(CartCountModel cartCountModel)? success,
    TResult? Function(CartCountModel cartCountModel, String message)? failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(CartCountModel cartCountModel)? loading,
    TResult Function(CartCountModel cartCountModel)? content,
    TResult Function(CartCountModel cartCountModel)? success,
    TResult Function(CartCountModel cartCountModel, String message)? failed,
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
  $CartCountStateCopyWith<CartCountState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CartCountStateCopyWith<$Res> {
  factory $CartCountStateCopyWith(
          CartCountState value, $Res Function(CartCountState) then) =
      _$CartCountStateCopyWithImpl<$Res, CartCountState>;
  @useResult
  $Res call({CartCountModel cartCountModel});

  $CartCountModelCopyWith<$Res> get cartCountModel;
}

/// @nodoc
class _$CartCountStateCopyWithImpl<$Res, $Val extends CartCountState>
    implements $CartCountStateCopyWith<$Res> {
  _$CartCountStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cartCountModel = null,
  }) {
    return _then(_value.copyWith(
      cartCountModel: null == cartCountModel
          ? _value.cartCountModel
          : cartCountModel // ignore: cast_nullable_to_non_nullable
              as CartCountModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CartCountModelCopyWith<$Res> get cartCountModel {
    return $CartCountModelCopyWith<$Res>(_value.cartCountModel, (value) {
      return _then(_value.copyWith(cartCountModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $CartCountStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CartCountModel cartCountModel});

  @override
  $CartCountModelCopyWith<$Res> get cartCountModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$CartCountStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cartCountModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == cartCountModel
          ? _value.cartCountModel
          : cartCountModel // ignore: cast_nullable_to_non_nullable
              as CartCountModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.cartCountModel);

  @override
  final CartCountModel cartCountModel;

  @override
  String toString() {
    return 'CartCountState.loading(cartCountModel: $cartCountModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.cartCountModel, cartCountModel) ||
                other.cartCountModel == cartCountModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, cartCountModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(CartCountModel cartCountModel) loading,
    required TResult Function(CartCountModel cartCountModel) content,
    required TResult Function(CartCountModel cartCountModel) success,
    required TResult Function(CartCountModel cartCountModel, String message)
        failed,
  }) {
    return loading(cartCountModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(CartCountModel cartCountModel)? loading,
    TResult? Function(CartCountModel cartCountModel)? content,
    TResult? Function(CartCountModel cartCountModel)? success,
    TResult? Function(CartCountModel cartCountModel, String message)? failed,
  }) {
    return loading?.call(cartCountModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(CartCountModel cartCountModel)? loading,
    TResult Function(CartCountModel cartCountModel)? content,
    TResult Function(CartCountModel cartCountModel)? success,
    TResult Function(CartCountModel cartCountModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(cartCountModel);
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

abstract class _Loading implements CartCountState {
  const factory _Loading(final CartCountModel cartCountModel) = _$LoadingImpl;

  @override
  CartCountModel get cartCountModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $CartCountStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CartCountModel cartCountModel});

  @override
  $CartCountModelCopyWith<$Res> get cartCountModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$CartCountStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cartCountModel = null,
  }) {
    return _then(_$ContentImpl(
      null == cartCountModel
          ? _value.cartCountModel
          : cartCountModel // ignore: cast_nullable_to_non_nullable
              as CartCountModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.cartCountModel);

  @override
  final CartCountModel cartCountModel;

  @override
  String toString() {
    return 'CartCountState.content(cartCountModel: $cartCountModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.cartCountModel, cartCountModel) ||
                other.cartCountModel == cartCountModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, cartCountModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(CartCountModel cartCountModel) loading,
    required TResult Function(CartCountModel cartCountModel) content,
    required TResult Function(CartCountModel cartCountModel) success,
    required TResult Function(CartCountModel cartCountModel, String message)
        failed,
  }) {
    return content(cartCountModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(CartCountModel cartCountModel)? loading,
    TResult? Function(CartCountModel cartCountModel)? content,
    TResult? Function(CartCountModel cartCountModel)? success,
    TResult? Function(CartCountModel cartCountModel, String message)? failed,
  }) {
    return content?.call(cartCountModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(CartCountModel cartCountModel)? loading,
    TResult Function(CartCountModel cartCountModel)? content,
    TResult Function(CartCountModel cartCountModel)? success,
    TResult Function(CartCountModel cartCountModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(cartCountModel);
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

abstract class _Content implements CartCountState {
  const factory _Content(final CartCountModel cartCountModel) = _$ContentImpl;

  @override
  CartCountModel get cartCountModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $CartCountStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CartCountModel cartCountModel});

  @override
  $CartCountModelCopyWith<$Res> get cartCountModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$CartCountStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cartCountModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == cartCountModel
          ? _value.cartCountModel
          : cartCountModel // ignore: cast_nullable_to_non_nullable
              as CartCountModel,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.cartCountModel);

  @override
  final CartCountModel cartCountModel;

  @override
  String toString() {
    return 'CartCountState.success(cartCountModel: $cartCountModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.cartCountModel, cartCountModel) ||
                other.cartCountModel == cartCountModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, cartCountModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(CartCountModel cartCountModel) loading,
    required TResult Function(CartCountModel cartCountModel) content,
    required TResult Function(CartCountModel cartCountModel) success,
    required TResult Function(CartCountModel cartCountModel, String message)
        failed,
  }) {
    return success(cartCountModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(CartCountModel cartCountModel)? loading,
    TResult? Function(CartCountModel cartCountModel)? content,
    TResult? Function(CartCountModel cartCountModel)? success,
    TResult? Function(CartCountModel cartCountModel, String message)? failed,
  }) {
    return success?.call(cartCountModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(CartCountModel cartCountModel)? loading,
    TResult Function(CartCountModel cartCountModel)? content,
    TResult Function(CartCountModel cartCountModel)? success,
    TResult Function(CartCountModel cartCountModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(cartCountModel);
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

abstract class _Success implements CartCountState {
  const factory _Success(final CartCountModel cartCountModel) = _$SuccessImpl;

  @override
  CartCountModel get cartCountModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $CartCountStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CartCountModel cartCountModel, String message});

  @override
  $CartCountModelCopyWith<$Res> get cartCountModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$CartCountStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cartCountModel = null,
    Object? message = null,
  }) {
    return _then(_$FailedImpl(
      null == cartCountModel
          ? _value.cartCountModel
          : cartCountModel // ignore: cast_nullable_to_non_nullable
              as CartCountModel,
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.cartCountModel, this.message);

  @override
  final CartCountModel cartCountModel;
  @override
  final String message;

  @override
  String toString() {
    return 'CartCountState.failed(cartCountModel: $cartCountModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.cartCountModel, cartCountModel) ||
                other.cartCountModel == cartCountModel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, cartCountModel, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(CartCountModel cartCountModel) loading,
    required TResult Function(CartCountModel cartCountModel) content,
    required TResult Function(CartCountModel cartCountModel) success,
    required TResult Function(CartCountModel cartCountModel, String message)
        failed,
  }) {
    return failed(cartCountModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(CartCountModel cartCountModel)? loading,
    TResult? Function(CartCountModel cartCountModel)? content,
    TResult? Function(CartCountModel cartCountModel)? success,
    TResult? Function(CartCountModel cartCountModel, String message)? failed,
  }) {
    return failed?.call(cartCountModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(CartCountModel cartCountModel)? loading,
    TResult Function(CartCountModel cartCountModel)? content,
    TResult Function(CartCountModel cartCountModel)? success,
    TResult Function(CartCountModel cartCountModel, String message)? failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(cartCountModel, message);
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

abstract class _Failed implements CartCountState {
  const factory _Failed(
      final CartCountModel cartCountModel, final String message) = _$FailedImpl;

  @override
  CartCountModel get cartCountModel;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
