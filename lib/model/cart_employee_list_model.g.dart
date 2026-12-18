// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_employee_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CartEmployeeListModelImpl _$$CartEmployeeListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CartEmployeeListModelImpl(
      custCode: json['cust_code'] as String? ?? "",
      customerName: json['customer_name'] as String? ?? "",
      empCode: json['emp_code'] as String? ?? "",
      empName: json['empl_name'] as String? ?? "",
      name: json['name'] as String? ?? "",
      mobNo: json['mob_no'] as String? ?? "",
      firm: json['firm'] as String? ?? "",
      userId: json['user_id'] as String? ?? "",
    );

Map<String, dynamic> _$$CartEmployeeListModelImplToJson(
        _$CartEmployeeListModelImpl instance) =>
    <String, dynamic>{
      'cust_code': instance.custCode,
      'customer_name': instance.customerName,
      'emp_code': instance.empCode,
      'empl_name': instance.empName,
      'name': instance.name,
      'mob_no': instance.mobNo,
      'firm': instance.firm,
      'user_id': instance.userId,
    };
