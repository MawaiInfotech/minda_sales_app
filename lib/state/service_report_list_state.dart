import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/service_report_list_model.dart';

part 'service_report_list_state.freezed.dart';

@freezed
class ServiceReportListState with _$ServiceReportListState {
  const factory ServiceReportListState.loading(List<ServiceReportListModel> serviceReportListModel) =_Loading;
  const factory ServiceReportListState.content(List<ServiceReportListModel> serviceReportListModel) =_Content;
  const factory ServiceReportListState.success(List<ServiceReportListModel> serviceReportListModel) =_Success;
  const factory ServiceReportListState.failed(List <ServiceReportListModel> serviceReportListModel, message) = _Failed;

  factory ServiceReportListState.initial() => const ServiceReportListState.content([]);
}
