// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_address_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

CartAddressModel _$CartAddressModelFromJson(Map<String, dynamic> json) {
  return _CartAddressModel.fromJson(json);
}

/// @nodoc
mixin _$CartAddressModel {
  String get name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;
  String get pincode => throw _privateConstructorUsedError;
  String get country => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CartAddressModelCopyWith<CartAddressModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CartAddressModelCopyWith<$Res> {
  factory $CartAddressModelCopyWith(
          CartAddressModel value, $Res Function(CartAddressModel) then) =
      _$CartAddressModelCopyWithImpl<$Res, CartAddressModel>;
  @useResult
  $Res call(
      {String name,
      String address,
      String city,
      String state,
      String pincode,
      String country});
}

/// @nodoc
class _$CartAddressModelCopyWithImpl<$Res, $Val extends CartAddressModel>
    implements $CartAddressModelCopyWith<$Res> {
  _$CartAddressModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? address = null,
    Object? city = null,
    Object? state = null,
    Object? pincode = null,
    Object? country = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      pincode: null == pincode
          ? _value.pincode
          : pincode // ignore: cast_nullable_to_non_nullable
              as String,
      country: null == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CartAddressModelImplCopyWith<$Res>
    implements $CartAddressModelCopyWith<$Res> {
  factory _$$CartAddressModelImplCopyWith(_$CartAddressModelImpl value,
          $Res Function(_$CartAddressModelImpl) then) =
      __$$CartAddressModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      String address,
      String city,
      String state,
      String pincode,
      String country});
}

/// @nodoc
class __$$CartAddressModelImplCopyWithImpl<$Res>
    extends _$CartAddressModelCopyWithImpl<$Res, _$CartAddressModelImpl>
    implements _$$CartAddressModelImplCopyWith<$Res> {
  __$$CartAddressModelImplCopyWithImpl(_$CartAddressModelImpl _value,
      $Res Function(_$CartAddressModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? address = null,
    Object? city = null,
    Object? state = null,
    Object? pincode = null,
    Object? country = null,
  }) {
    return _then(_$CartAddressModelImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      pincode: null == pincode
          ? _value.pincode
          : pincode // ignore: cast_nullable_to_non_nullable
              as String,
      country: null == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CartAddressModelImpl implements _CartAddressModel {
  const _$CartAddressModelImpl(
      {this.name = "",
      this.address = "",
      this.city = "",
      this.state = "",
      this.pincode = "",
      this.country = ""});

  factory _$CartAddressModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CartAddressModelImplFromJson(json);

  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String city;
  @override
  @JsonKey()
  final String state;
  @override
  @JsonKey()
  final String pincode;
  @override
  @JsonKey()
  final String country;

  @override
  String toString() {
    return 'CartAddressModel(name: $name, address: $address, city: $city, state: $state, pincode: $pincode, country: $country)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CartAddressModelImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.pincode, pincode) || other.pincode == pincode) &&
            (identical(other.country, country) || other.country == country));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, address, city, state, pincode, country);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CartAddressModelImplCopyWith<_$CartAddressModelImpl> get copyWith =>
      __$$CartAddressModelImplCopyWithImpl<_$CartAddressModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CartAddressModelImplToJson(
      this,
    );
  }
}

abstract class _CartAddressModel implements CartAddressModel {
  const factory _CartAddressModel(
      {final String name,
      final String address,
      final String city,
      final String state,
      final String pincode,
      final String country}) = _$CartAddressModelImpl;

  factory _CartAddressModel.fromJson(Map<String, dynamic> json) =
      _$CartAddressModelImpl.fromJson;

  @override
  String get name;
  @override
  String get address;
  @override
  String get city;
  @override
  String get state;
  @override
  String get pincode;
  @override
  String get country;
  @override
  @JsonKey(ignore: true)
  _$$CartAddressModelImplCopyWith<_$CartAddressModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
