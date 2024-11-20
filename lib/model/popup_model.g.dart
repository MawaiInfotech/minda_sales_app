// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popup_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PopUpModelImpl _$$PopUpModelImplFromJson(Map<String, dynamic> json) =>
    _$PopUpModelImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      image: json['image'] as String? ?? '',
      partNo: json['part_no'] as String? ?? '',
      type: json['type'] as String? ?? '',
      imagePath: json['image_path'] as String? ?? '',
    );

Map<String, dynamic> _$$PopUpModelImplToJson(_$PopUpModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'part_no': instance.partNo,
      'type': instance.type,
      'image_path': instance.imagePath,
    };
