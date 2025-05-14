import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/checkinout_list_model.dart';

part 'day_checkinout_model.g.dart';
part 'day_checkinout_model.freezed.dart';

@freezed
class DayCheckInOutModel with _$DayCheckInOutModel{
  const factory DayCheckInOutModel({
    @JsonKey(name: "type") @Default("") String type,
    @JsonKey(name: "date") @Default("") String date,
    @JsonKey(name: "time") @Default("") String startTime,
    @JsonKey(name: "address") @Default("") String startAddress,
    @JsonKey(name: "time1") @Default("") String endTime,
    @JsonKey(name: "address1") @Default("") String endAddress,
  }) = _DayCheckInOutModel;

  factory DayCheckInOutModel.fromJson(Map<String, dynamic> json) => _$DayCheckInOutModelFromJson(json);
}