import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/service_report_list_model.dart';

part 'service_report_view_state.freezed.dart';

@freezed
class ServiceReportViewState with _$ServiceReportViewState {
  const factory ServiceReportViewState.loading(ServiceReportListModel serviceReportListModel) = _Loading;
  const factory ServiceReportViewState.content(ServiceReportListModel serviceReportListModel) = _Content;
  const factory ServiceReportViewState.success(ServiceReportListModel serviceReportListModel) = _Success;
  const factory ServiceReportViewState.failed( ServiceReportListModel serviceReportListModel, String message) =
  _Failed;

  factory ServiceReportViewState.initial() => const ServiceReportViewState.content(ServiceReportListModel());
}