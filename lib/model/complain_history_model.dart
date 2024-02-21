import 'package:freezed_annotation/freezed_annotation.dart';

part 'complain_history_model.g.dart';
part 'complain_history_model.freezed.dart';

@freezed
class ComplainHistoryModel with _$ComplainHistoryModel{
  const factory ComplainHistoryModel({
    @JsonKey(name: "token") @Default("") String token,
    @JsonKey(name: "cust_code") @Default("") String customerCode,
    @JsonKey(name: "name") @Default("") String name,
    @JsonKey(name: "cust_type") @Default("") String customerType,
    @JsonKey(name: "remark") @Default("") String remark,
    @JsonKey(name: "status") @Default("") String status,
    @JsonKey(name: "date") @Default("") String date,
    @JsonKey(name: "image1") @Default("") String image1,
    @JsonKey(name: "image2") @Default("") String image2,
    @JsonKey(name: "image3") @Default("") String image3,
    @JsonKey(name: "image4") @Default("") String image4,

  }) = _ComplainHistoryModel;

  factory ComplainHistoryModel.fromJson(Map<String, dynamic> json) => _$ComplainHistoryModelFromJson(json);
}