// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wl_employee_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WlEmployeeListModelImpl _$$WlEmployeeListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WlEmployeeListModelImpl(
      custCode: json['firm_shop'] as String? ?? "",
      customerName: json['customer_name'] as String? ?? "",
    );

Map<String, dynamic> _$$WlEmployeeListModelImplToJson(
        _$WlEmployeeListModelImpl instance) =>
    <String, dynamic>{
      'firm_shop': instance.custCode,
      'customer_name': instance.customerName,
    };
