import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_chart_model.freezed.dart';
part 'device_chart_model.g.dart';

@freezed
class DeviceChartModel with _$DeviceChartModel {
  const factory DeviceChartModel({
    @Default(false) bool status,
    @Default("") String filter,
    @JsonKey(name: "deviceid")
    @Default("")
    String deviceId,
    @JsonKey(name: "total_records")
    @Default(0)
    int totalRecords,

    @Default(DeviceChart())
    DeviceChart chart,

    @JsonKey(name: "table_data")
    @Default([])
    List<DeviceTableData> tableData,
  }) = _DeviceChartModel;

  factory DeviceChartModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceChartModelFromJson(json);
}


@freezed
class DeviceChart with _$DeviceChart {
  const factory DeviceChart({
    @Default([])
    List<String> labels,

    @JsonKey(name: "keycount")
    @Default([])
    List<int> keyCount,

    @JsonKey(name: "flatcut")
    @Default([])
    List<int> flatCut,

    @JsonKey(name: "bitcut")
    @Default([])
    List<int> bitCut,

    @JsonKey(name: "singleside")
    @Default([])
    List<int> singleSide,

    @JsonKey(name: "doubleside")
    @Default([])
    List<int> doubleSide,

    @Default([])
    List<double> energy,

    @Default([])
    List<int> runtime,
  }) = _DeviceChart;

  factory DeviceChart.fromJson(Map<String, dynamic> json) =>
      _$DeviceChartFromJson(json);
}


@freezed
class DeviceTableData with _$DeviceTableData {
  const factory DeviceTableData({
    @Default("")
    String id,

    @JsonKey(name: "deviceid")
    @Default("")
    String deviceId,

    @Default("")
    String keycount,

    @JsonKey(name: "production_qty")
    @Default("")
    String productionQty,

    @Default("")
    String runtime,

    @Default("")
    String bitcut,

    @Default("")
    String flatcut,

    @Default("")
    String singleside,

    @Default("")
    String doubleside,

    @Default("")
    String energy,

    @Default("")
    String rssi,

    @Default("")
    String status,

    @Default("")
    String ver,

    @JsonKey(name: "production_date")
    @Default("")
    String productionDate,

    @JsonKey(name: "created_at")
    @Default("")
    String createdAt,

    @JsonKey(name: "updated_at")
    @Default("")
    String updatedAt,
  }) = _DeviceTableData;

  factory DeviceTableData.fromJson(Map<String, dynamic> json) =>
      _$DeviceTableDataFromJson(json);
}