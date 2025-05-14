import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/cart_model.dart';
import 'package:minda_sales/model/daily_activity_model.dart';

part 'daily_activity_state.freezed.dart';

@freezed
class DailyActivityState with _$DailyActivityState {
  const factory DailyActivityState.loading(DailyActivityModel dailyActivityModel) =_Loading;
  const factory DailyActivityState.content(DailyActivityModel dailyActivityModel) =_Content;
  const factory DailyActivityState.success(DailyActivityModel dailyActivityModel) =_Success;
  const factory DailyActivityState.failed(DailyActivityModel dailyActivityModel, message) = _Failed;

  factory DailyActivityState.initial() => const DailyActivityState.content(DailyActivityModel());
}
