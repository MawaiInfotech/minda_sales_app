// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CartAddressModelImpl _$$CartAddressModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CartAddressModelImpl(
      name: json['name'] as String? ?? "",
      address: json['address'] as String? ?? "",
      city: json['city'] as String? ?? "",
      state: json['state'] as String? ?? "",
      pincode: json['pincode'] as String? ?? "",
      country: json['country'] as String? ?? "",
    );

Map<String, dynamic> _$$CartAddressModelImplToJson(
        _$CartAddressModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'address': instance.address,
      'city': instance.city,
      'state': instance.state,
      'pincode': instance.pincode,
      'country': instance.country,
    };
