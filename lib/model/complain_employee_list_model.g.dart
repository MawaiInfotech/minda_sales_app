// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complain_employee_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ComplainEmployeeListModelImpl _$$ComplainEmployeeListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ComplainEmployeeListModelImpl(
      custCode: json['cust_code'] as String? ?? "",
      name: json['name'] as String? ?? "",
      tokenId: json['token'] as String? ?? "",
      mobileNo: json['mob_no'] as String? ?? "",
    );

Map<String, dynamic> _$$ComplainEmployeeListModelImplToJson(
        _$ComplainEmployeeListModelImpl instance) =>
    <String, dynamic>{
      'cust_code': instance.custCode,
      'name': instance.name,
      'token': instance.tokenId,
      'mob_no': instance.mobileNo,
    };
