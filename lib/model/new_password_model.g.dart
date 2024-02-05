// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_password_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NewPasswordModelImpl _$$NewPasswordModelImplFromJson(
        Map<String, dynamic> json) =>
    _$NewPasswordModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$NewPasswordModelImplToJson(
        _$NewPasswordModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
