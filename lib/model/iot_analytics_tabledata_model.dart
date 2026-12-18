import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/iot_analytics_tabledata_list_model.dart';

part 'iot_analytics_tabledata_model.g.dart';
part 'iot_analytics_tabledata_model.freezed.dart';

@freezed
class IotAnalyticsTabledataModel with _$IotAnalyticsTabledataModel{
  const factory IotAnalyticsTabledataModel({
    @JsonKey(name: "deviceid") @Default("") String deviceId,
    @JsonKey(name: "from_date") @Default("") String fromDate,
    @JsonKey(name: "to_date") @Default("") String toDate,
    @JsonKey(name: "total_records") @Default(0) int totalRecords,
    @JsonKey(name: "pdf_url") @Default("") String pdfUrl,
    @Default(<IotAnalyticsTabledataListModel> []) List<IotAnalyticsTabledataListModel> table_data,
  }) = _IotAnalyticsTabledataModel;

  factory IotAnalyticsTabledataModel.fromJson(Map<String, dynamic> json) => _$IotAnalyticsTabledataModelFromJson(json);
}