// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_count_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CartCountModelImpl _$$CartCountModelImplFromJson(Map<String, dynamic> json) =>
    _$CartCountModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      data: (json['data'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CartCountModelImplToJson(
        _$CartCountModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
