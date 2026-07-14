import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/submit_service_report_model.dart';

part 'submit_service_report_state.freezed.dart';

@freezed
class SubmitServiceReportState with _$SubmitServiceReportState {
  const factory SubmitServiceReportState.loading(SubmitServiceReportModel submitServiceReportModel) = _Loading;
  const factory SubmitServiceReportState.content(SubmitServiceReportModel submitServiceReportModel) = _Content;
  const factory SubmitServiceReportState.success(SubmitServiceReportModel submitServiceReportModel, String? message, int? id, String? mobileNo) = _Success;
  const factory SubmitServiceReportState.failed( SubmitServiceReportModel submitServiceReportModel, String message) = _Failed;

  factory SubmitServiceReportState.initial() => const SubmitServiceReportState.content(SubmitServiceReportModel());
}