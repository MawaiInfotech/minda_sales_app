// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheme_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SchemeModelImpl _$$SchemeModelImplFromJson(Map<String, dynamic> json) =>
    _$SchemeModelImpl(
      schemeId: json['schemeid'] as String? ?? "",
      schemeName: json['scheme_name'] as String? ?? "",
      prodId: json['prod_id'] as String? ?? "",
      remark: json['remark'] as String? ?? "",
      fromDate: json['frm_dt'] as String? ?? "",
      toDate: json['to_dt'] as String? ?? "",
    );

Map<String, dynamic> _$$SchemeModelImplToJson(_$SchemeModelImpl instance) =>
    <String, dynamic>{
      'schemeid': instance.schemeId,
      'scheme_name': instance.schemeName,
      'prod_id': instance.prodId,
      'remark': instance.remark,
      'frm_dt': instance.fromDate,
      'to_dt': instance.toDate,
    };
