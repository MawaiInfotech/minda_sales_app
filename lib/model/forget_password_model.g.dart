// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forget_password_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ForgetPasswordModelImpl _$$ForgetPasswordModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ForgetPasswordModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      cust_code: json['cust_code'] as String? ?? "",
    );

Map<String, dynamic> _$$ForgetPasswordModelImplToJson(
        _$ForgetPasswordModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'cust_code': instance.cust_code,
    };
