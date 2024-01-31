import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_details_model.g.dart';
part 'location_details_model.freezed.dart';

@freezed
class LocationDetailsModel with _$LocationDetailsModel{
  const factory LocationDetailsModel({
    @JsonKey(name: "officepunch") @Default("") String officePunch,
    @JsonKey(name: "address") @Default("") String address,
    @JsonKey(name: "p_type") @Default("") String punchType,
    @JsonKey(name: "dateFormatted") @Default("") String date,
    @JsonKey(name: "timeFormatted") @Default("") String time,
    @JsonKey(name: "p_type_main") @Default("") String punchTypeMain,
  }) = _LocationDetailsModel;

  factory LocationDetailsModel.fromJson(Map<String, dynamic> json) => _$LocationDetailsModelFromJson(json);
}