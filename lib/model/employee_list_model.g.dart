// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EmployeeListModelImpl _$$EmployeeListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$EmployeeListModelImpl(
      custCode: json['cust_code'] as String? ?? "",
      name: json['name'] as String? ?? "",
      mobileNo: json['mob_no'] as String? ?? "",
      firmName: json['firm'] as String? ?? "",
      custName: json['customer_name'] as String? ?? "",
    );

Map<String, dynamic> _$$EmployeeListModelImplToJson(
        _$EmployeeListModelImpl instance) =>
    <String, dynamic>{
      'cust_code': instance.custCode,
      'name': instance.name,
      'mob_no': instance.mobileNo,
      'firm': instance.firmName,
      'customer_name': instance.custName,
    };
