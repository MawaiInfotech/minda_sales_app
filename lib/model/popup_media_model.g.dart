// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popup_media_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PopupMediaModelImpl _$$PopupMediaModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PopupMediaModelImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      prod_id: json['prod_id'] as String? ?? "",
      name: json['name'] as String? ?? "",
      type: json['type'] as String? ?? "",
      media: json['media'] as String? ?? "",
      vidType: json['vid_type'] as String? ?? "",
      image_path: json['image_path'] as String? ?? "",
    );

Map<String, dynamic> _$$PopupMediaModelImplToJson(
        _$PopupMediaModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'prod_id': instance.prod_id,
      'name': instance.name,
      'type': instance.type,
      'media': instance.media,
      'vid_type': instance.vidType,
      'image_path': instance.image_path,
    };
