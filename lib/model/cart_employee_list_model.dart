import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_employee_list_model.g.dart';
part 'cart_employee_list_model.freezed.dart';

@freezed
class CartEmployeeListModel with _$CartEmployeeListModel{
  const factory CartEmployeeListModel({
    @JsonKey(name: "cust_code") @Default("") String custCode,
    @JsonKey(name: "customer_name") @Default("") String customerName,
    @JsonKey(name: "emp_code") @Default("") String empCode,
    @JsonKey(name: "empl_name") @Default("") String empName,
  }) = _CartEmployeeListModel;

  factory CartEmployeeListModel.fromJson(Map<String, dynamic> json) => _$CartEmployeeListModelFromJson(json);
}