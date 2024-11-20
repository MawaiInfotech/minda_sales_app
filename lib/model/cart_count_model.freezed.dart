// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_count_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CartCountModel _$CartCountModelFromJson(Map<String, dynamic> json) {
  return _CartCountModel.fromJson(json);
}

/// @nodoc
mixin _$CartCountModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  int get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CartCountModelCopyWith<CartCountModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CartCountModelCopyWith<$Res> {
  factory $CartCountModelCopyWith(
          CartCountModel value, $Res Function(CartCountModel) then) =
      _$CartCountModelCopyWithImpl<$Res, CartCountModel>;
  @useResult
  $Res call({bool status, String message, int data});
}

/// @nodoc
class _$CartCountModelCopyWithImpl<$Res, $Val extends CartCountModel>
    implements $CartCountModelCopyWith<$Res> {
  _$CartCountModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = null,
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
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CartCountModelImplCopyWith<$Res>
    implements $CartCountModelCopyWith<$Res> {
  factory _$$CartCountModelImplCopyWith(_$CartCountModelImpl value,
          $Res Function(_$CartCountModelImpl) then) =
      __$$CartCountModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, int data});
}

/// @nodoc
class __$$CartCountModelImplCopyWithImpl<$Res>
    extends _$CartCountModelCopyWithImpl<$Res, _$CartCountModelImpl>
    implements _$$CartCountModelImplCopyWith<$Res> {
  __$$CartCountModelImplCopyWithImpl(
      _$CartCountModelImpl _value, $Res Function(_$CartCountModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$CartCountModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CartCountModelImpl implements _CartCountModel {
  const _$CartCountModelImpl(
      {this.status = false, this.message = "", this.data = 0});

  factory _$CartCountModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CartCountModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final int data;

  @override
  String toString() {
    return 'CartCountModel(status: $status, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CartCountModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CartCountModelImplCopyWith<_$CartCountModelImpl> get copyWith =>
      __$$CartCountModelImplCopyWithImpl<_$CartCountModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CartCountModelImplToJson(
      this,
    );
  }
}

abstract class _CartCountModel implements CartCountModel {
  const factory _CartCountModel(
      {final bool status,
      final String message,
      final int data}) = _$CartCountModelImpl;

  factory _CartCountModel.fromJson(Map<String, dynamic> json) =
      _$CartCountModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  int get data;
  @override
  @JsonKey(ignore: true)
  _$$CartCountModelImplCopyWith<_$CartCountModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
