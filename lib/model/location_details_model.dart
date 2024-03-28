import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_details_model.g.dart';
part 'location_details_model.freezed.dart';

@freezed
class LocationDetailsModel with _$LocationDetailsModel{
  const factory LocationDetailsModel({
    @JsonKey(name: "empcode") @Default("") String empCode,
    @JsonKey(name: "empname") @Default("") String empName,
    @JsonKey(name: "rawdata_app_id") @Default(0) int appId,
    @JsonKey(name: "officepunch") @Default("") String officePunch,
    @JsonKey(name: "address") @Default("") String address,
    @JsonKey(name: "p_type") @Default("") String punchType,
    @JsonKey(name: "cust_cd") @Default("") String cust_cd,
    @JsonKey(name: "remark") @Default("") String remark,
    @JsonKey(name: "purpose") @Default("") String purpose,
    @JsonKey(name: "cust_name_ns") @Default("") String cust_name_ns,
    @JsonKey(name: "remark_type") @Default("") String remarkType,
    @JsonKey(name: "cust_type") @Default("") String custType,
    @JsonKey(name: "cust_city") @Default("") String custCity,
    @JsonKey(name: "name") @Default("") String name,
    @JsonKey(name: "dateFormatted") @Default("") String dateFormatted,
    @JsonKey(name: "timeFormatted") @Default("") String timeFormatted,
    @JsonKey(name: "imagepath") @Default("") String imagePath,
    @JsonKey(name: "p_type_main") @Default("") String punchTypeMain,
  }) = _LocationDetailsModel;

  factory LocationDetailsModel.fromJson(Map<String, dynamic> json) => _$LocationDetailsModelFromJson(json);
}