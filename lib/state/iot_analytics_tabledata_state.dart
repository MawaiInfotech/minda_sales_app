import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/iot_analytics_tabledata_model.dart';

part 'iot_analytics_tabledata_state.freezed.dart';

@freezed
class IotAnalyticsTabledataState with _$IotAnalyticsTabledataState {
  const factory IotAnalyticsTabledataState.loading(IotAnalyticsTabledataModel model) =_Loading;
  const factory IotAnalyticsTabledataState.content(IotAnalyticsTabledataModel model) =_Content;
  const factory IotAnalyticsTabledataState.success(IotAnalyticsTabledataModel model) =_Success;
  const factory IotAnalyticsTabledataState.failed(IotAnalyticsTabledataModel model, message) = _Failed;

  factory IotAnalyticsTabledataState.initial() => const IotAnalyticsTabledataState.content(IotAnalyticsTabledataModel());
}
