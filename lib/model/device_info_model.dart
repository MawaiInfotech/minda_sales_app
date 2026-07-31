import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/device_info_details_model.dart';
import 'package:minda_sales/model/devicefeed_details_model.dart';


part 'device_info_model.g.dart';
part 'device_info_model.freezed.dart';

@freezed
class DeviceInfoModel with _$DeviceInfoModel{
  const factory DeviceInfoModel({
    @JsonKey(name: "mchinestatus") @Default("") String machineStatus,
    @JsonKey(name: "motorHealthname") @Default("") String motorHealthName,
    @JsonKey(name: "machineid") @Default("") String machineId,
    @JsonKey(name: "serialnumber") @Default("") String serialNumber,
    @JsonKey(name: "devicefeed") DeviceFeedDetailsModel? deviceFeed,
    @JsonKey(name: "information") DeviceInfoDetailsModel? deviceInfo,
  }) = _DeviceInfoModel;

  factory DeviceInfoModel.fromJson(Map<String, dynamic> json) => _$DeviceInfoModelFromJson(json);
}