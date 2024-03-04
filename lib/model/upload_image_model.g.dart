// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_image_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UploadImageModelImpl _$$UploadImageModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UploadImageModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$UploadImageModelImplToJson(
        _$UploadImageModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
