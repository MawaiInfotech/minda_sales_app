// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complain_terms_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ComplainTermsModelImpl _$$ComplainTermsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ComplainTermsModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      data: json['data'] as String? ?? "",
    );

Map<String, dynamic> _$$ComplainTermsModelImplToJson(
        _$ComplainTermsModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
