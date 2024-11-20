// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LocationDetailsModelImpl _$$LocationDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LocationDetailsModelImpl(
      empCode: json['empcode'] as String? ?? "",
      empName: json['empname'] as String? ?? "",
      appId: (json['rawdata_app_id'] as num?)?.toInt() ?? 0,
      officePunch: json['officepunch'] as String? ?? "",
      address: json['address'] as String? ?? "",
      punchType: json['p_type'] as String? ?? "",
      cust_cd: json['cust_cd'] as String? ?? "",
      remark: json['remark'] as String? ?? "",
      purpose: json['purpose'] as String? ?? "",
      cust_name_ns: json['cust_name_ns'] as String? ?? "",
      remarkType: json['remark_type'] as String? ?? "",
      custType: json['cust_type'] as String? ?? "",
      custCity: json['cust_city'] as String? ?? "",
      name: json['name'] as String? ?? "",
      dateFormatted: json['dateFormatted'] as String? ?? "",
      timeFormatted: json['timeFormatted'] as String? ?? "",
      imagePath: json['imagepath'] as String? ?? "",
      punchTypeMain: json['p_type_main'] as String? ?? "",
    );

Map<String, dynamic> _$$LocationDetailsModelImplToJson(
        _$LocationDetailsModelImpl instance) =>
    <String, dynamic>{
      'empcode': instance.empCode,
      'empname': instance.empName,
      'rawdata_app_id': instance.appId,
      'officepunch': instance.officePunch,
      'address': instance.address,
      'p_type': instance.punchType,
      'cust_cd': instance.cust_cd,
      'remark': instance.remark,
      'purpose': instance.purpose,
      'cust_name_ns': instance.cust_name_ns,
      'remark_type': instance.remarkType,
      'cust_type': instance.custType,
      'cust_city': instance.custCity,
      'name': instance.name,
      'dateFormatted': instance.dateFormatted,
      'timeFormatted': instance.timeFormatted,
      'imagepath': instance.imagePath,
      'p_type_main': instance.punchTypeMain,
    };
