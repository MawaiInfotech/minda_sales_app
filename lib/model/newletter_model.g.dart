// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'newletter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NewletterModelImpl _$$NewletterModelImplFromJson(Map<String, dynamic> json) =>
    _$NewletterModelImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      date: json['date'] as String? ?? "",
      name: json['name'] as String? ?? "",
      image: json['image'] as String? ?? "",
      pdf: json['pdf'] as String? ?? "",
      imagePath: json['image_path'] as String? ?? "",
      pdfPath: json['pdf_path'] as String? ?? "",
    );

Map<String, dynamic> _$$NewletterModelImplToJson(
        _$NewletterModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'name': instance.name,
      'image': instance.image,
      'pdf': instance.pdf,
      'image_path': instance.imagePath,
      'pdf_path': instance.pdfPath,
    };
