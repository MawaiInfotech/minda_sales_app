import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/complain_employee_list_model.dart';

part 'complain_employee_list_state.freezed.dart';

@freezed
class ComplainEmployeeListState with _$ComplainEmployeeListState {
  const factory ComplainEmployeeListState.loading(List<ComplainEmployeeListModel> complainEmployeeListModel) =_Loading;
  const factory ComplainEmployeeListState.content(List<ComplainEmployeeListModel> complainEmployeeListModel) =_Content;
  const factory ComplainEmployeeListState.success(List<ComplainEmployeeListModel> complainEmployeeListModel) =_Success;
  const factory ComplainEmployeeListState.failed(List<ComplainEmployeeListModel> complainEmployeeListModel, message) = _Failed;

  factory ComplainEmployeeListState.initial() => const ComplainEmployeeListState.content([]);
}
