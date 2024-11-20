// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_employee_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CartEmployeeListState {
  List<CartEmployeeListModel> get cartEmployeeListModel =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        loading,
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        content,
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        success,
    required TResult Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        loading,
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        content,
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        success,
    TResult? Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        loading,
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        content,
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        success,
    TResult Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)?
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
  $CartEmployeeListStateCopyWith<CartEmployeeListState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CartEmployeeListStateCopyWith<$Res> {
  factory $CartEmployeeListStateCopyWith(CartEmployeeListState value,
          $Res Function(CartEmployeeListState) then) =
      _$CartEmployeeListStateCopyWithImpl<$Res, CartEmployeeListState>;
  @useResult
  $Res call({List<CartEmployeeListModel> cartEmployeeListModel});
}

/// @nodoc
class _$CartEmployeeListStateCopyWithImpl<$Res,
        $Val extends CartEmployeeListState>
    implements $CartEmployeeListStateCopyWith<$Res> {
  _$CartEmployeeListStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cartEmployeeListModel = null,
  }) {
    return _then(_value.copyWith(
      cartEmployeeListModel: null == cartEmployeeListModel
          ? _value.cartEmployeeListModel
          : cartEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<CartEmployeeListModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $CartEmployeeListStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CartEmployeeListModel> cartEmployeeListModel});
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$CartEmployeeListStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cartEmployeeListModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == cartEmployeeListModel
          ? _value._cartEmployeeListModel
          : cartEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<CartEmployeeListModel>,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(final List<CartEmployeeListModel> cartEmployeeListModel)
      : _cartEmployeeListModel = cartEmployeeListModel;

  final List<CartEmployeeListModel> _cartEmployeeListModel;
  @override
  List<CartEmployeeListModel> get cartEmployeeListModel {
    if (_cartEmployeeListModel is EqualUnmodifiableListView)
      return _cartEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cartEmployeeListModel);
  }

  @override
  String toString() {
    return 'CartEmployeeListState.loading(cartEmployeeListModel: $cartEmployeeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            const DeepCollectionEquality()
                .equals(other._cartEmployeeListModel, _cartEmployeeListModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_cartEmployeeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        loading,
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        content,
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        success,
    required TResult Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)
        failed,
  }) {
    return loading(cartEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        loading,
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        content,
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        success,
    TResult? Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)?
        failed,
  }) {
    return loading?.call(cartEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        loading,
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        content,
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        success,
    TResult Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(cartEmployeeListModel);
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

abstract class _Loading implements CartEmployeeListState {
  const factory _Loading(
      final List<CartEmployeeListModel> cartEmployeeListModel) = _$LoadingImpl;

  @override
  List<CartEmployeeListModel> get cartEmployeeListModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $CartEmployeeListStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CartEmployeeListModel> cartEmployeeListModel});
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$CartEmployeeListStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cartEmployeeListModel = null,
  }) {
    return _then(_$ContentImpl(
      null == cartEmployeeListModel
          ? _value._cartEmployeeListModel
          : cartEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<CartEmployeeListModel>,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(final List<CartEmployeeListModel> cartEmployeeListModel)
      : _cartEmployeeListModel = cartEmployeeListModel;

  final List<CartEmployeeListModel> _cartEmployeeListModel;
  @override
  List<CartEmployeeListModel> get cartEmployeeListModel {
    if (_cartEmployeeListModel is EqualUnmodifiableListView)
      return _cartEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cartEmployeeListModel);
  }

  @override
  String toString() {
    return 'CartEmployeeListState.content(cartEmployeeListModel: $cartEmployeeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            const DeepCollectionEquality()
                .equals(other._cartEmployeeListModel, _cartEmployeeListModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_cartEmployeeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        loading,
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        content,
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        success,
    required TResult Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)
        failed,
  }) {
    return content(cartEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        loading,
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        content,
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        success,
    TResult? Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)?
        failed,
  }) {
    return content?.call(cartEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        loading,
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        content,
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        success,
    TResult Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(cartEmployeeListModel);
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

abstract class _Content implements CartEmployeeListState {
  const factory _Content(
      final List<CartEmployeeListModel> cartEmployeeListModel) = _$ContentImpl;

  @override
  List<CartEmployeeListModel> get cartEmployeeListModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $CartEmployeeListStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CartEmployeeListModel> cartEmployeeListModel});
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$CartEmployeeListStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cartEmployeeListModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == cartEmployeeListModel
          ? _value._cartEmployeeListModel
          : cartEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<CartEmployeeListModel>,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(final List<CartEmployeeListModel> cartEmployeeListModel)
      : _cartEmployeeListModel = cartEmployeeListModel;

  final List<CartEmployeeListModel> _cartEmployeeListModel;
  @override
  List<CartEmployeeListModel> get cartEmployeeListModel {
    if (_cartEmployeeListModel is EqualUnmodifiableListView)
      return _cartEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cartEmployeeListModel);
  }

  @override
  String toString() {
    return 'CartEmployeeListState.success(cartEmployeeListModel: $cartEmployeeListModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            const DeepCollectionEquality()
                .equals(other._cartEmployeeListModel, _cartEmployeeListModel));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_cartEmployeeListModel));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        loading,
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        content,
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        success,
    required TResult Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)
        failed,
  }) {
    return success(cartEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        loading,
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        content,
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        success,
    TResult? Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)?
        failed,
  }) {
    return success?.call(cartEmployeeListModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        loading,
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        content,
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        success,
    TResult Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(cartEmployeeListModel);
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

abstract class _Success implements CartEmployeeListState {
  const factory _Success(
      final List<CartEmployeeListModel> cartEmployeeListModel) = _$SuccessImpl;

  @override
  List<CartEmployeeListModel> get cartEmployeeListModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $CartEmployeeListStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<CartEmployeeListModel> cartEmployeeListModel, dynamic message});
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$CartEmployeeListStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cartEmployeeListModel = null,
    Object? message = freezed,
  }) {
    return _then(_$FailedImpl(
      null == cartEmployeeListModel
          ? _value._cartEmployeeListModel
          : cartEmployeeListModel // ignore: cast_nullable_to_non_nullable
              as List<CartEmployeeListModel>,
      freezed == message ? _value.message! : message,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(
      final List<CartEmployeeListModel> cartEmployeeListModel, this.message)
      : _cartEmployeeListModel = cartEmployeeListModel;

  final List<CartEmployeeListModel> _cartEmployeeListModel;
  @override
  List<CartEmployeeListModel> get cartEmployeeListModel {
    if (_cartEmployeeListModel is EqualUnmodifiableListView)
      return _cartEmployeeListModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cartEmployeeListModel);
  }

  @override
  final dynamic message;

  @override
  String toString() {
    return 'CartEmployeeListState.failed(cartEmployeeListModel: $cartEmployeeListModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            const DeepCollectionEquality()
                .equals(other._cartEmployeeListModel, _cartEmployeeListModel) &&
            const DeepCollectionEquality().equals(other.message, message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_cartEmployeeListModel),
      const DeepCollectionEquality().hash(message));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        loading,
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        content,
    required TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)
        success,
    required TResult Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)
        failed,
  }) {
    return failed(cartEmployeeListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        loading,
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        content,
    TResult? Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        success,
    TResult? Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)?
        failed,
  }) {
    return failed?.call(cartEmployeeListModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        loading,
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        content,
    TResult Function(List<CartEmployeeListModel> cartEmployeeListModel)?
        success,
    TResult Function(
            List<CartEmployeeListModel> cartEmployeeListModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(cartEmployeeListModel, message);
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

abstract class _Failed implements CartEmployeeListState {
  const factory _Failed(final List<CartEmployeeListModel> cartEmployeeListModel,
      final dynamic message) = _$FailedImpl;

  @override
  List<CartEmployeeListModel> get cartEmployeeListModel;
  dynamic get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
