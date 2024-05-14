// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderHistoryModelImpl _$$OrderHistoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderHistoryModelImpl(
      orderNo: json['order_no'] as String? ?? "",
      orderDate: json['order_date'] as String? ?? "",
      custCode: json['customer_code'] as String? ?? "",
      totalAmount: json['totalAmount'] as String? ?? "",
      custName: json['customer_name'] as String? ?? "",
      orderStatus: json['order_status'] as String? ?? "",
      schemeflag: json['schemeflag'] as String? ?? "",
    );

Map<String, dynamic> _$$OrderHistoryModelImplToJson(
        _$OrderHistoryModelImpl instance) =>
    <String, dynamic>{
      'order_no': instance.orderNo,
      'order_date': instance.orderDate,
      'customer_code': instance.custCode,
      'totalAmount': instance.totalAmount,
      'customer_name': instance.custName,
      'order_status': instance.orderStatus,
      'schemeflag': instance.schemeflag,
    };
