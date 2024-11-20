// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complain_progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ComplainProgressModelImpl _$$ComplainProgressModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ComplainProgressModelImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      tokenId: json['token_id'] as String? ?? "",
      remark: json['remark'] as String? ?? "",
      status: json['status'] as String? ?? "",
      date: json['date'] as String? ?? "",
      time: json['time'] as String? ?? "",
      subType: json['sub_type'] as String? ?? "",
      visibleMode: json['visible_mode'] as String? ?? "",
      image: json['image'] as String? ?? "",
      link: json['link'] as String? ?? "",
      pdf: json['pdf'] as String? ?? "",
    );

Map<String, dynamic> _$$ComplainProgressModelImplToJson(
        _$ComplainProgressModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'token_id': instance.tokenId,
      'remark': instance.remark,
      'status': instance.status,
      'date': instance.date,
      'time': instance.time,
      'sub_type': instance.subType,
      'visible_mode': instance.visibleMode,
      'image': instance.image,
      'link': instance.link,
      'pdf': instance.pdf,
    };
