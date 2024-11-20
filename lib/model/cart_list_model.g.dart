// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CartListModelImpl _$$CartListModelImplFromJson(Map<String, dynamic> json) =>
    _$CartListModelImpl(
      cartNo: (json['cart_no'] as num?)?.toInt() ?? 0,
      productCode: json['product_code'] as String? ?? "",
      description: json['description'] as String? ?? "",
      quantity: json['quantity'] as String? ?? "",
      rate: json['rate'] as String? ?? "",
      ammount: json['ammount'] as String? ?? "",
      moq: json['moq'] as String? ?? "",
      custCode: json['cust_code'] as String? ?? "",
      netRate: json['net_rate'] as String? ?? "",
      orderDate: json['order_dt'] as String? ?? "",
      leadTime: json['lead_time'] as String? ?? "",
      empCode: json['emp_cd'] as String? ?? "",
      cartDate: json['cart_date'] as String? ?? "",
      dis_amt: json['dis_amt'] as String? ?? "",
      schmeapply: json['schmeapply'] as String? ?? "",
      schemeRemark: json['schm_remark'] as String? ?? "",
      imagePath: json['image_path'] as String? ?? "",
    );

Map<String, dynamic> _$$CartListModelImplToJson(_$CartListModelImpl instance) =>
    <String, dynamic>{
      'cart_no': instance.cartNo,
      'product_code': instance.productCode,
      'description': instance.description,
      'quantity': instance.quantity,
      'rate': instance.rate,
      'ammount': instance.ammount,
      'moq': instance.moq,
      'cust_code': instance.custCode,
      'net_rate': instance.netRate,
      'order_dt': instance.orderDate,
      'lead_time': instance.leadTime,
      'emp_cd': instance.empCode,
      'cart_date': instance.cartDate,
      'dis_amt': instance.dis_amt,
      'schmeapply': instance.schmeapply,
      'schm_remark': instance.schemeRemark,
      'image_path': instance.imagePath,
    };
