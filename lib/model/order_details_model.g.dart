// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderDetailsModelImpl _$$OrderDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderDetailsModelImpl(
      orderNo: json['order_no'] as String? ?? "",
      orderDate: json['order_date'] as String? ?? "",
      custCode: json['customer_code'] as String? ?? "",
      billingAddress: json['bill_addr'] as String? ?? "",
      name: json['name'] as String? ?? "",
      orderStatus: json['order_status'] as String? ?? "",
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      data: (json['data'] as List<dynamic>?)
              ?.map((e) =>
                  OrderDetailsListModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <OrderDetailsListModel>[],
    );

Map<String, dynamic> _$$OrderDetailsModelImplToJson(
        _$OrderDetailsModelImpl instance) =>
    <String, dynamic>{
      'order_no': instance.orderNo,
      'order_date': instance.orderDate,
      'customer_code': instance.custCode,
      'bill_addr': instance.billingAddress,
      'name': instance.name,
      'order_status': instance.orderStatus,
      'totalAmount': instance.totalAmount,
      'data': instance.data,
    };
