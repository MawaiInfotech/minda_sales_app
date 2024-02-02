import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/wl_employee_list_model.dart';

part 'wl_employee_list_state.freezed.dart';

@freezed
class WlEmployeeListState with _$WlEmployeeListState {
  const factory WlEmployeeListState.loading(List<WlEmployeeListModel> wlEmployeeListModel) =_Loading;
  const factory WlEmployeeListState.content(List<WlEmployeeListModel> wlEmployeeListModel) =_Content;
  const factory WlEmployeeListState.success(List<WlEmployeeListModel> wlEmployeeListModel) =_Success;
  const factory WlEmployeeListState.failed(List<WlEmployeeListModel> wlEmployeeListModel, message) = _Failed;

  factory WlEmployeeListState.initial() => const WlEmployeeListState.content([]);
}
