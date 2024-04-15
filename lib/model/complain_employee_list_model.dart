import 'package:freezed_annotation/freezed_annotation.dart';

part 'complain_employee_list_model.g.dart';
part 'complain_employee_list_model.freezed.dart';

@freezed
class ComplainEmployeeListModel with _$ComplainEmployeeListModel{
  const factory ComplainEmployeeListModel({
    @JsonKey(name: "cust_code") @Default("") String custCode,
    @JsonKey(name: "name") @Default("") String name,
    @JsonKey(name: "token") @Default("") String tokenId,
    @JsonKey(name: "mob_no") @Default("") String mobileNo,
  }) = _ComplainEmployeeListModel;

  factory ComplainEmployeeListModel.fromJson(Map<String, dynamic> json) => _$ComplainEmployeeListModelFromJson(json);
}