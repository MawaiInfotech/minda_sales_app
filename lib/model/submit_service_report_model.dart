import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_service_report_model.g.dart';
part 'submit_service_report_model.freezed.dart';

@freezed
class SubmitServiceReportModel with _$SubmitServiceReportModel{
  const factory SubmitServiceReportModel({
    @Default(false) bool status,
    @Default("") String message,
    @Default("") String mobile_no,
    @Default(0) int id,
  }) = _SubmitServiceReportModel;

  factory SubmitServiceReportModel.fromJson(Map<String, dynamic> json) => _$SubmitServiceReportModelFromJson(json);
}