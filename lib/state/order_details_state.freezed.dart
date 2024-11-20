// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_details_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$OrderDetailsState {
  OrderDetailsModel get orderDetailsModel => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(OrderDetailsModel orderDetailsModel) loading,
    required TResult Function(OrderDetailsModel orderDetailsModel) content,
    required TResult Function(OrderDetailsModel orderDetailsModel) success,
    required TResult Function(
            OrderDetailsModel orderDetailsModel, dynamic message)
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OrderDetailsModel orderDetailsModel)? loading,
    TResult? Function(OrderDetailsModel orderDetailsModel)? content,
    TResult? Function(OrderDetailsModel orderDetailsModel)? success,
    TResult? Function(OrderDetailsModel orderDetailsModel, dynamic message)?
        failed,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OrderDetailsModel orderDetailsModel)? loading,
    TResult Function(OrderDetailsModel orderDetailsModel)? content,
    TResult Function(OrderDetailsModel orderDetailsModel)? success,
    TResult Function(OrderDetailsModel orderDetailsModel, dynamic message)?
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
  $OrderDetailsStateCopyWith<OrderDetailsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderDetailsStateCopyWith<$Res> {
  factory $OrderDetailsStateCopyWith(
          OrderDetailsState value, $Res Function(OrderDetailsState) then) =
      _$OrderDetailsStateCopyWithImpl<$Res, OrderDetailsState>;
  @useResult
  $Res call({OrderDetailsModel orderDetailsModel});

  $OrderDetailsModelCopyWith<$Res> get orderDetailsModel;
}

/// @nodoc
class _$OrderDetailsStateCopyWithImpl<$Res, $Val extends OrderDetailsState>
    implements $OrderDetailsStateCopyWith<$Res> {
  _$OrderDetailsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderDetailsModel = null,
  }) {
    return _then(_value.copyWith(
      orderDetailsModel: null == orderDetailsModel
          ? _value.orderDetailsModel
          : orderDetailsModel // ignore: cast_nullable_to_non_nullable
              as OrderDetailsModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OrderDetailsModelCopyWith<$Res> get orderDetailsModel {
    return $OrderDetailsModelCopyWith<$Res>(_value.orderDetailsModel, (value) {
      return _then(_value.copyWith(orderDetailsModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res>
    implements $OrderDetailsStateCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({OrderDetailsModel orderDetailsModel});

  @override
  $OrderDetailsModelCopyWith<$Res> get orderDetailsModel;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$OrderDetailsStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderDetailsModel = null,
  }) {
    return _then(_$LoadingImpl(
      null == orderDetailsModel
          ? _value.orderDetailsModel
          : orderDetailsModel // ignore: cast_nullable_to_non_nullable
              as OrderDetailsModel,
    ));
  }
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl(this.orderDetailsModel);

  @override
  final OrderDetailsModel orderDetailsModel;

  @override
  String toString() {
    return 'OrderDetailsState.loading(orderDetailsModel: $orderDetailsModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingImpl &&
            (identical(other.orderDetailsModel, orderDetailsModel) ||
                other.orderDetailsModel == orderDetailsModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderDetailsModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      __$$LoadingImplCopyWithImpl<_$LoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(OrderDetailsModel orderDetailsModel) loading,
    required TResult Function(OrderDetailsModel orderDetailsModel) content,
    required TResult Function(OrderDetailsModel orderDetailsModel) success,
    required TResult Function(
            OrderDetailsModel orderDetailsModel, dynamic message)
        failed,
  }) {
    return loading(orderDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OrderDetailsModel orderDetailsModel)? loading,
    TResult? Function(OrderDetailsModel orderDetailsModel)? content,
    TResult? Function(OrderDetailsModel orderDetailsModel)? success,
    TResult? Function(OrderDetailsModel orderDetailsModel, dynamic message)?
        failed,
  }) {
    return loading?.call(orderDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OrderDetailsModel orderDetailsModel)? loading,
    TResult Function(OrderDetailsModel orderDetailsModel)? content,
    TResult Function(OrderDetailsModel orderDetailsModel)? success,
    TResult Function(OrderDetailsModel orderDetailsModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(orderDetailsModel);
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

abstract class _Loading implements OrderDetailsState {
  const factory _Loading(final OrderDetailsModel orderDetailsModel) =
      _$LoadingImpl;

  @override
  OrderDetailsModel get orderDetailsModel;
  @override
  @JsonKey(ignore: true)
  _$$LoadingImplCopyWith<_$LoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res>
    implements $OrderDetailsStateCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
          _$ContentImpl value, $Res Function(_$ContentImpl) then) =
      __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({OrderDetailsModel orderDetailsModel});

  @override
  $OrderDetailsModelCopyWith<$Res> get orderDetailsModel;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$OrderDetailsStateCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
      _$ContentImpl _value, $Res Function(_$ContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderDetailsModel = null,
  }) {
    return _then(_$ContentImpl(
      null == orderDetailsModel
          ? _value.orderDetailsModel
          : orderDetailsModel // ignore: cast_nullable_to_non_nullable
              as OrderDetailsModel,
    ));
  }
}

/// @nodoc

class _$ContentImpl implements _Content {
  const _$ContentImpl(this.orderDetailsModel);

  @override
  final OrderDetailsModel orderDetailsModel;

  @override
  String toString() {
    return 'OrderDetailsState.content(orderDetailsModel: $orderDetailsModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.orderDetailsModel, orderDetailsModel) ||
                other.orderDetailsModel == orderDetailsModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderDetailsModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(OrderDetailsModel orderDetailsModel) loading,
    required TResult Function(OrderDetailsModel orderDetailsModel) content,
    required TResult Function(OrderDetailsModel orderDetailsModel) success,
    required TResult Function(
            OrderDetailsModel orderDetailsModel, dynamic message)
        failed,
  }) {
    return content(orderDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OrderDetailsModel orderDetailsModel)? loading,
    TResult? Function(OrderDetailsModel orderDetailsModel)? content,
    TResult? Function(OrderDetailsModel orderDetailsModel)? success,
    TResult? Function(OrderDetailsModel orderDetailsModel, dynamic message)?
        failed,
  }) {
    return content?.call(orderDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OrderDetailsModel orderDetailsModel)? loading,
    TResult Function(OrderDetailsModel orderDetailsModel)? content,
    TResult Function(OrderDetailsModel orderDetailsModel)? success,
    TResult Function(OrderDetailsModel orderDetailsModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (content != null) {
      return content(orderDetailsModel);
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

abstract class _Content implements OrderDetailsState {
  const factory _Content(final OrderDetailsModel orderDetailsModel) =
      _$ContentImpl;

  @override
  OrderDetailsModel get orderDetailsModel;
  @override
  @JsonKey(ignore: true)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res>
    implements $OrderDetailsStateCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({OrderDetailsModel orderDetailsModel});

  @override
  $OrderDetailsModelCopyWith<$Res> get orderDetailsModel;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$OrderDetailsStateCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderDetailsModel = null,
  }) {
    return _then(_$SuccessImpl(
      null == orderDetailsModel
          ? _value.orderDetailsModel
          : orderDetailsModel // ignore: cast_nullable_to_non_nullable
              as OrderDetailsModel,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl(this.orderDetailsModel);

  @override
  final OrderDetailsModel orderDetailsModel;

  @override
  String toString() {
    return 'OrderDetailsState.success(orderDetailsModel: $orderDetailsModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.orderDetailsModel, orderDetailsModel) ||
                other.orderDetailsModel == orderDetailsModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderDetailsModel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(OrderDetailsModel orderDetailsModel) loading,
    required TResult Function(OrderDetailsModel orderDetailsModel) content,
    required TResult Function(OrderDetailsModel orderDetailsModel) success,
    required TResult Function(
            OrderDetailsModel orderDetailsModel, dynamic message)
        failed,
  }) {
    return success(orderDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OrderDetailsModel orderDetailsModel)? loading,
    TResult? Function(OrderDetailsModel orderDetailsModel)? content,
    TResult? Function(OrderDetailsModel orderDetailsModel)? success,
    TResult? Function(OrderDetailsModel orderDetailsModel, dynamic message)?
        failed,
  }) {
    return success?.call(orderDetailsModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OrderDetailsModel orderDetailsModel)? loading,
    TResult Function(OrderDetailsModel orderDetailsModel)? content,
    TResult Function(OrderDetailsModel orderDetailsModel)? success,
    TResult Function(OrderDetailsModel orderDetailsModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(orderDetailsModel);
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

abstract class _Success implements OrderDetailsState {
  const factory _Success(final OrderDetailsModel orderDetailsModel) =
      _$SuccessImpl;

  @override
  OrderDetailsModel get orderDetailsModel;
  @override
  @JsonKey(ignore: true)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailedImplCopyWith<$Res>
    implements $OrderDetailsStateCopyWith<$Res> {
  factory _$$FailedImplCopyWith(
          _$FailedImpl value, $Res Function(_$FailedImpl) then) =
      __$$FailedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({OrderDetailsModel orderDetailsModel, dynamic message});

  @override
  $OrderDetailsModelCopyWith<$Res> get orderDetailsModel;
}

/// @nodoc
class __$$FailedImplCopyWithImpl<$Res>
    extends _$OrderDetailsStateCopyWithImpl<$Res, _$FailedImpl>
    implements _$$FailedImplCopyWith<$Res> {
  __$$FailedImplCopyWithImpl(
      _$FailedImpl _value, $Res Function(_$FailedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderDetailsModel = null,
    Object? message = freezed,
  }) {
    return _then(_$FailedImpl(
      null == orderDetailsModel
          ? _value.orderDetailsModel
          : orderDetailsModel // ignore: cast_nullable_to_non_nullable
              as OrderDetailsModel,
      freezed == message ? _value.message! : message,
    ));
  }
}

/// @nodoc

class _$FailedImpl implements _Failed {
  const _$FailedImpl(this.orderDetailsModel, this.message);

  @override
  final OrderDetailsModel orderDetailsModel;
  @override
  final dynamic message;

  @override
  String toString() {
    return 'OrderDetailsState.failed(orderDetailsModel: $orderDetailsModel, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailedImpl &&
            (identical(other.orderDetailsModel, orderDetailsModel) ||
                other.orderDetailsModel == orderDetailsModel) &&
            const DeepCollectionEquality().equals(other.message, message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderDetailsModel,
      const DeepCollectionEquality().hash(message));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      __$$FailedImplCopyWithImpl<_$FailedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(OrderDetailsModel orderDetailsModel) loading,
    required TResult Function(OrderDetailsModel orderDetailsModel) content,
    required TResult Function(OrderDetailsModel orderDetailsModel) success,
    required TResult Function(
            OrderDetailsModel orderDetailsModel, dynamic message)
        failed,
  }) {
    return failed(orderDetailsModel, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OrderDetailsModel orderDetailsModel)? loading,
    TResult? Function(OrderDetailsModel orderDetailsModel)? content,
    TResult? Function(OrderDetailsModel orderDetailsModel)? success,
    TResult? Function(OrderDetailsModel orderDetailsModel, dynamic message)?
        failed,
  }) {
    return failed?.call(orderDetailsModel, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OrderDetailsModel orderDetailsModel)? loading,
    TResult Function(OrderDetailsModel orderDetailsModel)? content,
    TResult Function(OrderDetailsModel orderDetailsModel)? success,
    TResult Function(OrderDetailsModel orderDetailsModel, dynamic message)?
        failed,
    required TResult orElse(),
  }) {
    if (failed != null) {
      return failed(orderDetailsModel, message);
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

abstract class _Failed implements OrderDetailsState {
  const factory _Failed(
          final OrderDetailsModel orderDetailsModel, final dynamic message) =
      _$FailedImpl;

  @override
  OrderDetailsModel get orderDetailsModel;
  dynamic get message;
  @override
  @JsonKey(ignore: true)
  _$$FailedImplCopyWith<_$FailedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
