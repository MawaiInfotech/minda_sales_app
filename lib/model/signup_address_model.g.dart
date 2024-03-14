// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignupAddressModelImpl _$$SignupAddressModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SignupAddressModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      address: json['address'] as String? ?? "",
    );

Map<String, dynamic> _$$SignupAddressModelImplToJson(
        _$SignupAddressModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'address': instance.address,
    };
