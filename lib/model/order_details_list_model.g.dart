// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_details_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderDetailsListModelImpl _$$OrderDetailsListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderDetailsListModelImpl(
      productCode: json['product_code'] as String? ?? "",
      description: json['description'] as String? ?? "",
      quantity: json['quantity'] as String? ?? "",
      rate: json['rate'] as String? ?? "",
      amount: json['ammount'] as String? ?? "",
      lineId: json['line_id'] as String? ?? "",
      moq: json['moq'] as String? ?? "",
      discount: json['discount'] as String? ?? "",
      schm_type: json['schm_type'] as String? ?? "",
      schemeRemark: json['schm_remark'] as String? ?? "",
      imagePath: json['imagepath'] as String? ?? "",
    );

Map<String, dynamic> _$$OrderDetailsListModelImplToJson(
        _$OrderDetailsListModelImpl instance) =>
    <String, dynamic>{
      'product_code': instance.productCode,
      'description': instance.description,
      'quantity': instance.quantity,
      'rate': instance.rate,
      'ammount': instance.amount,
      'line_id': instance.lineId,
      'moq': instance.moq,
      'discount': instance.discount,
      'schm_type': instance.schm_type,
      'schm_remark': instance.schemeRemark,
      'imagepath': instance.imagePath,
    };
