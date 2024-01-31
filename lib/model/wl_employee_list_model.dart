import 'package:freezed_annotation/freezed_annotation.dart';

part 'wl_employee_list_model.g.dart';
part 'wl_employee_list_model.freezed.dart';

@freezed
class WlEmployeeListModel with _$WlEmployeeListModel{
  const factory WlEmployeeListModel({
    @JsonKey(name: "firm_shop") @Default("") String custCode,
    @JsonKey(name: "customer_name") @Default("") String customerName,
  }) = _WlEmployeeListModel;

  factory WlEmployeeListModel.fromJson(Map<String, dynamic> json) => _$WlEmployeeListModelFromJson(json);
}