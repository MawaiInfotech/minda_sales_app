// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheme_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SchemeListModelImpl _$$SchemeListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SchemeListModelImpl(
      remark: json['scheme_name'] as String? ?? "",
      schemeid: json['scheme_id'] as String? ?? "",
    );

Map<String, dynamic> _$$SchemeListModelImplToJson(
        _$SchemeListModelImpl instance) =>
    <String, dynamic>{
      'scheme_name': instance.remark,
      'scheme_id': instance.schemeid,
    };
