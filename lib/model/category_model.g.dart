// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CategoryModelImpl _$$CategoryModelImplFromJson(Map<String, dynamic> json) =>
    _$CategoryModelImpl(
      controlCode: json['cate_cd'] as String? ?? "",
      meaning: json['cate_desc'] as String? ?? "",
      image: json['img'] as String? ?? "",
    );

Map<String, dynamic> _$$CategoryModelImplToJson(_$CategoryModelImpl instance) =>
    <String, dynamic>{
      'cate_cd': instance.controlCode,
      'cate_desc': instance.meaning,
      'img': instance.image,
    };
