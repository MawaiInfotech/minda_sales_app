import 'package:freezed_annotation/freezed_annotation.dart';

part 'iot_analytics_tabledata_list_model.g.dart';
part 'iot_analytics_tabledata_list_model.freezed.dart';

@freezed
class IotAnalyticsTabledataListModel with _$IotAnalyticsTabledataListModel{
  const factory IotAnalyticsTabledataListModel({
    @JsonKey(name: "id") @Default("") String id,
    @JsonKey(name: "deviceid") @Default("") String deviceId,
    @JsonKey(name: "keycount") @Default("") String keyCount,
    @JsonKey(name: "production_qty") @Default("") String productionQty,
    @JsonKey(name: "runtime") @Default("") String runtime,
    @JsonKey(name: "bitcut") @Default("") String bitCut,
    @JsonKey(name: "flatcut") @Default("") String flatCut,
    @JsonKey(name: "singleside") @Default("") String singleSide,
    @JsonKey(name: "doubleside") @Default("") String doubleSide,
    @JsonKey(name: "energy") @Default("") String energy,
    @JsonKey(name: "rssi") @Default("") String rssi,
    @JsonKey(name: "status") @Default("") String status,
    @JsonKey(name: "ver") @Default("") String ver,
    @JsonKey(name: "production_date") @Default("") String productionDate,
    @JsonKey(name: "created_at") @Default("") String createdAt,
    @JsonKey(name: "updated_at") @Default("") String updatedAt,

  }) = _IotAnalyticsTabledataListModel;

  factory IotAnalyticsTabledataListModel.fromJson(Map<String, dynamic> json) => _$IotAnalyticsTabledataListModelFromJson(json);
}