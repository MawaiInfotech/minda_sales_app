// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalogue_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CatalogueModelImpl _$$CatalogueModelImplFromJson(Map<String, dynamic> json) =>
    _$CatalogueModelImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? "",
      image: json['image'] as String? ?? "",
      pdf: json['pdf'] as String? ?? "",
      imagePath: json['image_path'] as String? ?? "",
      pdfPath: json['pdf_path'] as String? ?? "",
    );

Map<String, dynamic> _$$CatalogueModelImplToJson(
        _$CatalogueModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'pdf': instance.pdf,
      'image_path': instance.imagePath,
      'pdf_path': instance.pdfPath,
    };
