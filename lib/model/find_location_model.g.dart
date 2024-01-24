// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'find_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FindLocationModelImpl _$$FindLocationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$FindLocationModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$FindLocationModelImplToJson(
        _$FindLocationModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
