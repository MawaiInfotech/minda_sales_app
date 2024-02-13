// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_complain_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubmitComplainModelImpl _$$SubmitComplainModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubmitComplainModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$SubmitComplainModelImplToJson(
        _$SubmitComplainModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
