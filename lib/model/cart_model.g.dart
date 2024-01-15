// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CartModelImpl _$$CartModelImplFromJson(Map<String, dynamic> json) =>
    _$CartModelImpl(
      cartNo: json['cart_no'] as int? ?? 0,
      productCode: json['product_code'] as String? ?? "",
      description: json['description'] as String? ?? "",
      quantity: json['quantity'] as String? ?? "",
      rate: json['rate'] as String? ?? "",
      ammount: json['ammount'] as String? ?? "",
      orderQty: json['order_qty'] as String? ?? "",
      custCode: json['cust_code'] as String? ?? "",
      netRate: json['net_rate'] as String? ?? "",
      orderDate: json['order_dt'] as String? ?? "",
      leadTime: json['lead_time'] as String? ?? "",
      empCode: json['emp_cd'] as String? ?? "",
      cartDate: json['cart_date'] as String? ?? "",
    );

Map<String, dynamic> _$$CartModelImplToJson(_$CartModelImpl instance) =>
    <String, dynamic>{
      'cart_no': instance.cartNo,
      'product_code': instance.productCode,
      'description': instance.description,
      'quantity': instance.quantity,
      'rate': instance.rate,
      'ammount': instance.ammount,
      'order_qty': instance.orderQty,
      'cust_code': instance.custCode,
      'net_rate': instance.netRate,
      'order_dt': instance.orderDate,
      'lead_time': instance.leadTime,
      'emp_cd': instance.empCode,
      'cart_date': instance.cartDate,
    };
