import 'package:freezed_annotation/freezed_annotation.dart';

part 'holiday_model.g.dart';
part 'holiday_model.freezed.dart';

@freezed
class HolidayModel with _$HolidayModel{
  const factory HolidayModel({
    @JsonKey(name: "id") @Default(0) int id,
    @JsonKey(name: "h_name") @Default("") String name,
    @JsonKey(name: "h_date") @Default("") String holidayDate,
    @JsonKey(name: "status") @Default("") String status,
    @JsonKey(name: "date") @Default("") String date,
  }) = _HolidayModel;

  factory HolidayModel.fromJson(Map<String, dynamic> json) => _$HolidayModelFromJson(json);
}