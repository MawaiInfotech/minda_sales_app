// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_service_report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubmitServiceReportModelImpl _$$SubmitServiceReportModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubmitServiceReportModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      mobile_no: json['mobile_no'] as String? ?? "",
      id: (json['id'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SubmitServiceReportModelImplToJson(
        _$SubmitServiceReportModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'mobile_no': instance.mobile_no,
      'id': instance.id,
    };
