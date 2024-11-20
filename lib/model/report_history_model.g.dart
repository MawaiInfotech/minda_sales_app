// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReportHistoryModelImpl _$$ReportHistoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ReportHistoryModelImpl(
      empCode: json['empcode'] as String? ?? "",
      appId: (json['rawdata_app_id'] as num?)?.toInt() ?? 0,
      officePunch: json['officepunch'] as String? ?? "",
      address: json['address'] as String? ?? "",
      punchType: json['p_type'] as String? ?? "",
      cust_cd: json['cust_cd'] as String? ?? "",
      remark: json['remark'] as String? ?? "",
      purpose: json['purpose'] as String? ?? "",
      cust_name_ns: json['cust_name_ns'] as String? ?? "",
      remarkType: json['remark_type'] as String? ?? "",
      name: json['name'] as String? ?? "",
      mobile: json['mobile'] as String? ?? "",
      dateFormatted: json['dateFormatted'] as String? ?? "",
      timeFormatted: json['timeFormatted'] as String? ?? "",
      imagePath: json['imagepath'] as String? ?? "",
      punchTypeMain: json['p_type_main'] as String? ?? "",
      downloadLink: json['download_link'] as String? ?? "",
    );

Map<String, dynamic> _$$ReportHistoryModelImplToJson(
        _$ReportHistoryModelImpl instance) =>
    <String, dynamic>{
      'empcode': instance.empCode,
      'rawdata_app_id': instance.appId,
      'officepunch': instance.officePunch,
      'address': instance.address,
      'p_type': instance.punchType,
      'cust_cd': instance.cust_cd,
      'remark': instance.remark,
      'purpose': instance.purpose,
      'cust_name_ns': instance.cust_name_ns,
      'remark_type': instance.remarkType,
      'name': instance.name,
      'mobile': instance.mobile,
      'dateFormatted': instance.dateFormatted,
      'timeFormatted': instance.timeFormatted,
      'imagepath': instance.imagePath,
      'p_type_main': instance.punchTypeMain,
      'download_link': instance.downloadLink,
    };
