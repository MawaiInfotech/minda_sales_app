import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/holiday_model.dart';

part 'holiday_state.freezed.dart';

@freezed
class HolidayState with _$HolidayState {
  const factory HolidayState.loading(List<HolidayModel> holidayModel) =_Loading;
  const factory HolidayState.content(List<HolidayModel> holidayModel) =_Content;
  const factory HolidayState.success(List<HolidayModel> holidayModel) =_Success;
  const factory HolidayState.failed(List<HolidayModel> holidayModel, message) = _Failed;

  factory HolidayState.initial() => const HolidayState.content([]);
}
