// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signup_address_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SignupAddressModel _$SignupAddressModelFromJson(Map<String, dynamic> json) {
  return _SignupAddressModel.fromJson(json);
}

/// @nodoc
mixin _$SignupAddressModel {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SignupAddressModelCopyWith<SignupAddressModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SignupAddressModelCopyWith<$Res> {
  factory $SignupAddressModelCopyWith(
          SignupAddressModel value, $Res Function(SignupAddressModel) then) =
      _$SignupAddressModelCopyWithImpl<$Res, SignupAddressModel>;
  @useResult
  $Res call({bool status, String message, String address});
}

/// @nodoc
class _$SignupAddressModelCopyWithImpl<$Res, $Val extends SignupAddressModel>
    implements $SignupAddressModelCopyWith<$Res> {
  _$SignupAddressModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? address = null,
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
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SignupAddressModelImplCopyWith<$Res>
    implements $SignupAddressModelCopyWith<$Res> {
  factory _$$SignupAddressModelImplCopyWith(_$SignupAddressModelImpl value,
          $Res Function(_$SignupAddressModelImpl) then) =
      __$$SignupAddressModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, String address});
}

/// @nodoc
class __$$SignupAddressModelImplCopyWithImpl<$Res>
    extends _$SignupAddressModelCopyWithImpl<$Res, _$SignupAddressModelImpl>
    implements _$$SignupAddressModelImplCopyWith<$Res> {
  __$$SignupAddressModelImplCopyWithImpl(_$SignupAddressModelImpl _value,
      $Res Function(_$SignupAddressModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? address = null,
  }) {
    return _then(_$SignupAddressModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SignupAddressModelImpl implements _SignupAddressModel {
  const _$SignupAddressModelImpl(
      {this.status = false, this.message = "", this.address = ""});

  factory _$SignupAddressModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignupAddressModelImplFromJson(json);

  @override
  @JsonKey()
  final bool status;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String address;

  @override
  String toString() {
    return 'SignupAddressModel(status: $status, message: $message, address: $address)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignupAddressModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, address);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SignupAddressModelImplCopyWith<_$SignupAddressModelImpl> get copyWith =>
      __$$SignupAddressModelImplCopyWithImpl<_$SignupAddressModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SignupAddressModelImplToJson(
      this,
    );
  }
}

abstract class _SignupAddressModel implements SignupAddressModel {
  const factory _SignupAddressModel(
      {final bool status,
      final String message,
      final String address}) = _$SignupAddressModelImpl;

  factory _SignupAddressModel.fromJson(Map<String, dynamic> json) =
      _$SignupAddressModelImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  String get address;
  @override
  @JsonKey(ignore: true)
  _$$SignupAddressModelImplCopyWith<_$SignupAddressModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
