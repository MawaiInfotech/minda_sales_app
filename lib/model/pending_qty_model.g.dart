// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_qty_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PendingQtyModelImpl _$$PendingQtyModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PendingQtyModelImpl(
      orderNo: json['order_no'] as String? ?? "",
      orderDate: json['order_dt'] as String? ?? "",
      productCode: json['prod_cd'] as String? ?? "",
      productName: json['prod_name'] as String? ?? "",
      orderQty: json['ord_qty'] as String? ?? "",
      invoiceQty: json['inv_qty'] as String? ?? "",
      balanceQty: json['bal_qty'] as String? ?? "",
    );

Map<String, dynamic> _$$PendingQtyModelImplToJson(
        _$PendingQtyModelImpl instance) =>
    <String, dynamic>{
      'order_no': instance.orderNo,
      'order_dt': instance.orderDate,
      'prod_cd': instance.productCode,
      'prod_name': instance.productName,
      'ord_qty': instance.orderQty,
      'inv_qty': instance.invoiceQty,
      'bal_qty': instance.balanceQty,
    };
