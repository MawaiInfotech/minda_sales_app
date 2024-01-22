// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_confirm_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderConfirmModelImpl _$$OrderConfirmModelImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderConfirmModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$OrderConfirmModelImplToJson(
        _$OrderConfirmModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
