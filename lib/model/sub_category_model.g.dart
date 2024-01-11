// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubCategoryModelImpl _$$SubCategoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubCategoryModelImpl(
      controlCode: json['cate_cd'] as String? ?? "",
      meaning: json['cate_desc'] as String? ?? "",
      image: json['img'] as String? ?? "",
    );

Map<String, dynamic> _$$SubCategoryModelImplToJson(
        _$SubCategoryModelImpl instance) =>
    <String, dynamic>{
      'cate_cd': instance.controlCode,
      'cate_desc': instance.meaning,
      'img': instance.image,
    };
