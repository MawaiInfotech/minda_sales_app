import 'package:freezed_annotation/freezed_annotation.dart';

part 'daily_activity_list_model.g.dart';
part 'daily_activity_list_model.freezed.dart';

@freezed
class DailyActivityListModel with _$DailyActivityListModel{
  const factory DailyActivityListModel({
    @JsonKey(name: "s_no") @Default("") String srNo,
    @JsonKey(name: "empcode") @Default("") String empCode,
    @JsonKey(name: "check_in") @Default("") String checkIn,
    @JsonKey(name: "check_out") @Default("") String checkOut,
    @JsonKey(name: "duration_mins") @Default("") String durationMins,
    @JsonKey(name: "last_visit") @Default("") String lastVisit,
    @JsonKey(name: "address") @Default("") String address,
    @JsonKey(name: "address1") @Default("") String address1,
  }) = _DailyActivityListModel;

  factory DailyActivityListModel.fromJson(Map<String, dynamic> json) => _$DailyActivityListModelFromJson(json);
}