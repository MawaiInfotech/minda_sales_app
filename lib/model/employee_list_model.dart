import 'package:freezed_annotation/freezed_annotation.dart';

part 'employee_list_model.g.dart';
part 'employee_list_model.freezed.dart';

@freezed
class EmployeeListModel with _$EmployeeListModel{
  const factory EmployeeListModel({
    @JsonKey(name: "cust_code") @Default("") String custCode,
    @JsonKey(name: "name") @Default("") String name,
    @JsonKey(name: "mob_no") @Default("") String mobileNo,
    @JsonKey(name: "firm") @Default("") String firmName,
    @JsonKey(name: "customer_name") @Default("") String custName,
  }) = _EmployeeListModel;

  factory EmployeeListModel.fromJson(Map<String, dynamic> json) => _$EmployeeListModelFromJson(json);
}