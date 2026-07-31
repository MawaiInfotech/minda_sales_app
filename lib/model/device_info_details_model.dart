import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_info_details_model.freezed.dart';
part 'device_info_details_model.g.dart';

@freezed
class DeviceInfoDetailsModel with _$DeviceInfoDetailsModel {

  const factory DeviceInfoDetailsModel({
    @JsonKey(name: "machine_type") @Default("") String machineType,
    @JsonKey(name: "user_id") @Default("") String userId,
    @JsonKey(name: "deller_id") @Default("") String dealerId,
    @JsonKey(name: "machine_slno") @Default("") String machineSlno,
    @JsonKey(name: "motor_health") @Default("") String motorHealth,
    @JsonKey(name: "user_name") @Default("") String userName,
    @JsonKey(name: "user_city") @Default("") String userCity,
    @JsonKey(name: "deller_name") @Default("") String dealerName,
  }) = _DeviceInfoDetailsModel;


  factory DeviceInfoDetailsModel.fromJson(Map<String, dynamic> json) => _$DeviceInfoDetailsModelFromJson(json);
}