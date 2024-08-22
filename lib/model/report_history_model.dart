import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_history_model.g.dart';
part 'report_history_model.freezed.dart';

@freezed
class ReportHistoryModel with _$ReportHistoryModel{
  const factory ReportHistoryModel({
    @JsonKey(name: "empcode") @Default("") String empCode,
    @JsonKey(name: "rawdata_app_id") @Default(0) int appId,
    @JsonKey(name: "officepunch") @Default("") String officePunch,
    @JsonKey(name: "address") @Default("") String address,
    @JsonKey(name: "p_type") @Default("") String punchType,
    @JsonKey(name: "cust_cd") @Default("") String cust_cd,
    @JsonKey(name: "remark") @Default("") String remark,
    @JsonKey(name: "purpose") @Default("") String purpose,
    @JsonKey(name: "cust_name_ns") @Default("") String cust_name_ns,
    @JsonKey(name: "remark_type") @Default("") String remarkType,
    @JsonKey(name: "name") @Default("") String name,
    @JsonKey(name: "mobile") @Default("") String  mobile,
    @JsonKey(name: "dateFormatted") @Default("") String dateFormatted,
    @JsonKey(name: "timeFormatted") @Default("") String timeFormatted,
    @JsonKey(name: "imagepath") @Default("") String imagePath,
    @JsonKey(name: "p_type_main") @Default("") String punchTypeMain,
    @JsonKey(name: "download_link") @Default("") String downloadLink,
  }) = _ReportHistoryModel;

  factory ReportHistoryModel.fromJson(Map<String, dynamic> json) => _$ReportHistoryModelFromJson(json);
}