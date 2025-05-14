import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/cart_list_model.dart';
import 'package:minda_sales/model/daily_activity_list_model.dart';

part 'daily_activity_model.g.dart';
part 'daily_activity_model.freezed.dart';

@freezed
class DailyActivityModel with _$DailyActivityModel{
  const factory DailyActivityModel({
    @JsonKey(name: "Total_Visits") @Default("") String totalVisits,
    @JsonKey(name: "Total_Visit_Time") @Default("") String totalVisitTime,
    @JsonKey(name: "Total_Travel_Time") @Default("") String totalTravelTime,
    @JsonKey(name: "Total_Working_Hours") @Default("") String totalWorkingHours,
    @JsonKey(name: "Day_Start") @Default("") String dayStart,
    @JsonKey(name: "Day_End") @Default("") String dayEnd,
    @Default(<DailyActivityListModel> []) List<DailyActivityListModel> Visit_Details,
  }) = _DailyActivityModel;

  factory DailyActivityModel.fromJson(Map<String, dynamic> json) => _$DailyActivityModelFromJson(json);
}