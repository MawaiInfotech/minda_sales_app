// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HomeDataModelImpl _$$HomeDataModelImplFromJson(Map<String, dynamic> json) =>
    _$HomeDataModelImpl(
      file_id: json['file_id'] as String? ?? "",
      fileName: json['file_sname'] as String? ?? "",
      iconImage: json['iconimage'] as String? ?? "",
    );

Map<String, dynamic> _$$HomeDataModelImplToJson(_$HomeDataModelImpl instance) =>
    <String, dynamic>{
      'file_id': instance.file_id,
      'file_sname': instance.fileName,
      'iconimage': instance.iconImage,
    };
