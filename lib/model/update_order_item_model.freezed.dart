// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_order_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UpdateOrderItemModel _$UpdateOrderItemModelFromJson(Map<String, dynamic> json) {
  return _UpdateOrderItemModel.fromJson(json);
}

/// @nodoc
mixin _$UpdateOrderItemModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateOrderItemModelCopyWith<UpdateOrderItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateOrderItemModelCopyWith<$Res> {
  factory $UpdateOrderItemModelCopyWith(UpdateOrderItemModel value,
          $Res Function(UpdateOrderItemModel) then) =
      _$UpdateOrderItemModelCopyWithImpl<$Res, UpdateOrderItemModel>;
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class _$UpdateOrderItemModelCopyWithImpl<$Res,
        $Val extends UpdateOrderItemModel>
    implements $UpdateOrderItemModelCopyWith<$Res> {
  _$UpdateOrderItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateOrderItemModelImplCopyWith<$Res>
    implements $UpdateOrderItemModelCopyWith<$Res> {
  factory _$$UpdateOrderItemModelImplCopyWith(_$UpdateOrderItemModelImpl value,
          $Res Function(_$UpdateOrderItemModelImpl) then) =
      __$$UpdateOrderItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message});
}

/// @nodoc
class __$$UpdateOrderItemModelImplCopyWithImpl<$Res>
    extends _$UpdateOrderItemModelCopyWithImpl<$Res, _$UpdateOrderItemModelImpl>
    implements _$$UpdateOrderItemModelImplCopyWith<$Res> {
  __$$UpdateOrderItemModelImplCopyWithImpl(_$UpdateOrderItemModelImpl _value,
      $Res Function(_$UpdateOrderItemModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
  }) {
    return _then(_$UpdateOrderItemModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateOrderItemModelImpl implements _UpdateOrderItemModel {
  const _$UpdateOrderItemModelImpl({this.status = false, this.message = ""});

  factory _$UpdateOrderItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateOrderItemModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'UpdateOrderItemModel(status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateOrderItemModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateOrderItemModelImplCopyWith<_$UpdateOrderItemModelImpl>
      get copyWith =>
          __$$UpdateOrderItemModelImplCopyWithImpl<_$UpdateOrderItemModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateOrderItemModelImplToJson(
      this,
    );
  }
}

abstract class _UpdateOrderItemModel implements UpdateOrderItemModel {
  const factory _UpdateOrderItemModel(
      {final bool status, final String message}) = _$UpdateOrderItemModelImpl;

  factory _UpdateOrderItemModel.fromJson(Map<String, dynamic> json) =
      _$UpdateOrderItemModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$UpdateOrderItemModelImplCopyWith<_$UpdateOrderItemModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
