// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_complain_progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AddComplainProgressModelImpl _$$AddComplainProgressModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AddComplainProgressModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$AddComplainProgressModelImplToJson(
        _$AddComplainProgressModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
