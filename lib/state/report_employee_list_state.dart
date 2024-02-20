import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/report_employee_list_model.dart';

part 'report_employee_list_state.freezed.dart';

@freezed
class ReportEmployeeListState with _$ReportEmployeeListState {
  const factory ReportEmployeeListState.loading(List<ReportEmployeeListModel> reportEmployeeListModel) =_Loading;
  const factory ReportEmployeeListState.content(List<ReportEmployeeListModel> reportEmployeeListModel) =_Content;
  const factory ReportEmployeeListState.success(List<ReportEmployeeListModel> reportEmployeeListModel) =_Success;
  const factory ReportEmployeeListState.failed(List<ReportEmployeeListModel> reportEmployeeListModel, message) = _Failed;

  factory ReportEmployeeListState.initial() => const ReportEmployeeListState.content([]);
}
