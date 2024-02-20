import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_employee_list_model.g.dart';
part 'report_employee_list_model.freezed.dart';

@freezed
class ReportEmployeeListModel with _$ReportEmployeeListModel{
  const factory ReportEmployeeListModel({
    @JsonKey(name: "emp_code") @Default("") String empCode,
    @JsonKey(name: "empl_name") @Default("") String empName,
  }) = _ReportEmployeeListModel;

  factory ReportEmployeeListModel.fromJson(Map<String, dynamic> json) => _$ReportEmployeeListModelFromJson(json);
}