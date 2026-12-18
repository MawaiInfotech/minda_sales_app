import 'package:freezed_annotation/freezed_annotation.dart';

part 'iot_machine_list_model.g.dart';
part 'iot_machine_list_model.freezed.dart';

@freezed
class IotMachineListModel with _$IotMachineListModel{
  const factory IotMachineListModel({
    @JsonKey(name: "id") @Default("") String id,
    @JsonKey(name: "user_id") @Default("") String usrId,
    @JsonKey(name: "user_type") @Default("") String usrType,
    @JsonKey(name: "machine_slno") @Default("") String machineSlno,
    @JsonKey(name: "status") @Default("") String status,
    @JsonKey(name: "deller_id") @Default("") String dealerId,
    @JsonKey(name: "entry_dt") @Default("") String entryDt,
    @JsonKey(name: "machine_type") @Default("") String machineType,
    @JsonKey(name: "machin_no") @Default("") String machineNo,
    @JsonKey(name: "machine_pur_dt") @Default("") String machinePurDt,
    @JsonKey(name: "motor_health") @Default("") String motorHealth,
    @JsonKey(name: "flat_cutter_health") @Default("") String flatCutterHealth,
    @JsonKey(name: "bit_cutter_health") @Default("") String bitCutterHealth,
    @JsonKey(name: "owner") @Default("") String owner,
    @JsonKey(name: "firm") @Default("") String firm,
    @JsonKey(name: "keycount") @Default("") String keyCount,
    @JsonKey(name: "motorHealthname") @Default("") String motorHealthName,
    @JsonKey(name: "machine_code") @Default("") String machineCode,

  }) = _IotMachineListModel;

  factory IotMachineListModel.fromJson(Map<String, dynamic> json) => _$IotMachineListModelFromJson(json);
}