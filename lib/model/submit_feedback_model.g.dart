// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_feedback_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubmitFeedbackModelImpl _$$SubmitFeedbackModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubmitFeedbackModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$SubmitFeedbackModelImplToJson(
        _$SubmitFeedbackModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
