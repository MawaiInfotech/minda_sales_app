import 'package:freezed_annotation/freezed_annotation.dart';


part 'device_details_model.g.dart';
part 'device_details_model.freezed.dart';

@freezed
class DeviceDetailsModel with _$DeviceDetailsModel{
  const factory DeviceDetailsModel({
    @JsonKey(name: "id") @Default("") String id,
    @JsonKey(name: "deviceid") @Default("") String deviceId,
    @JsonKey(name: "status") @Default("") String status,
    @JsonKey(name: "keycount") @Default("") String keycount,
    @JsonKey(name: "runtime") @Default("") String runtime,
    @JsonKey(name: "bitcut") @Default("") String bitcut,
    @JsonKey(name: "flatcut") @Default("") String flatcut,
    @JsonKey(name: "singleside") @Default("") String singleside,
    @JsonKey(name: "doubleside") @Default("") String doubleside,
    @JsonKey(name: "ver") @Default("") String version,
    @JsonKey(name: "energy") @Default("") String energy,
    @JsonKey(name: "rssi") @Default("") String rssi,
    @JsonKey(name: "current") @Default("") String current,
    @JsonKey(name: "power") @Default("") String power,
    @JsonKey(name: "payload") @Default("") String payload,
    @JsonKey(name: "flat_cutter_health") @Default("") String flat_cutter_health,
    @JsonKey(name: "bit_cutter_health") @Default("") String bit_cutter_health,

  }) = _DeviceDetailsModel;

  factory DeviceDetailsModel.fromJson(Map<String, dynamic> json) => _$DeviceDetailsModelFromJson(json);
}