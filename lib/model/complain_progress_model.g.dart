// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complain_progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ComplainProgressModelImpl _$$ComplainProgressModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ComplainProgressModelImpl(
      id: json['id'] as int? ?? 0,
      tokenId: json['token_id'] as String? ?? "",
      remark: json['remark'] as String? ?? "",
      status: json['status'] as String? ?? "",
      date: json['date'] as String? ?? "",
      time: json['time'] as String? ?? "",
      image1Path: json['image1_path'] as String? ?? "",
      image2Path: json['image2_path'] as String? ?? "",
      image3Path: json['image3_path'] as String? ?? "",
      image4Path: json['image4_path'] as String? ?? "",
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
      'image1_path': instance.image1Path,
      'image2_path': instance.image2Path,
      'image3_path': instance.image3Path,
      'image4_path': instance.image4Path,
    };
