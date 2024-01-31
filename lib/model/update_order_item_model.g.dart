// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_order_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateOrderItemModelImpl _$$UpdateOrderItemModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateOrderItemModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$UpdateOrderItemModelImplToJson(
        _$UpdateOrderItemModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
