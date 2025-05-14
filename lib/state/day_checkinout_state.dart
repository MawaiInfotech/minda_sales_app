import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/checkinout_model.dart';
import 'package:minda_sales/model/day_checkinout_model.dart';

part 'day_checkinout_state.freezed.dart';

@freezed
class DayCheckInOutState with _$DayCheckInOutState {
  const factory DayCheckInOutState.loading(DayCheckInOutModel dayCheckInOutModel) =_Loading;
  const factory DayCheckInOutState.content(DayCheckInOutModel dayCheckInOutModel) =_Content;
  const factory DayCheckInOutState.success(DayCheckInOutModel dayCheckInOutModel) =_Success;
  const factory DayCheckInOutState.failed(DayCheckInOutModel dayCheckInOutModel, message) = _Failed;

  factory DayCheckInOutState.initial() => const DayCheckInOutState.content(DayCheckInOutModel());
}
