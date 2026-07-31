import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/device_chart_model.dart';


part 'device_chart_state.freezed.dart';

@freezed
class DeviceChartState with _$DeviceChartState {
  const factory DeviceChartState.loading(DeviceChartModel deviceChartModel) = _Loading;
  const factory DeviceChartState.content(DeviceChartModel deviceChartModel) = _Content;
  const factory DeviceChartState.success(DeviceChartModel deviceChartModel) = _Success;
  const factory DeviceChartState.failed( DeviceChartModel deviceChartModel, String message) = _Failed;

  factory DeviceChartState.initial() => const DeviceChartState.content(DeviceChartModel());
}