// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'iot_machine_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IotMachineListModelImpl _$$IotMachineListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$IotMachineListModelImpl(
      id: json['id'] as String? ?? "",
      usrId: json['user_id'] as String? ?? "",
      usrType: json['user_type'] as String? ?? "",
      machineSlno: json['machine_slno'] as String? ?? "",
      status: json['status'] as String? ?? "",
      dealerId: json['deller_id'] as String? ?? "",
      entryDt: json['entry_dt'] as String? ?? "",
      machineType: json['machine_type'] as String? ?? "",
      machineNo: json['machin_no'] as String? ?? "",
      machinePurDt: json['machine_pur_dt'] as String? ?? "",
      motorHealth: json['motor_health'] as String? ?? "",
      flatCutterHealth: json['flat_cutter_health'] as String? ?? "",
      bitCutterHealth: json['bit_cutter_health'] as String? ?? "",
      owner: json['owner'] as String? ?? "",
      firm: json['firm'] as String? ?? "",
      keyCount: json['keycount'] as String? ?? "",
      motorHealthName: json['motorHealthname'] as String? ?? "",
      machineCode: json['machine_code'] as String? ?? "",
    );

Map<String, dynamic> _$$IotMachineListModelImplToJson(
        _$IotMachineListModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.usrId,
      'user_type': instance.usrType,
      'machine_slno': instance.machineSlno,
      'status': instance.status,
      'deller_id': instance.dealerId,
      'entry_dt': instance.entryDt,
      'machine_type': instance.machineType,
      'machin_no': instance.machineNo,
      'machine_pur_dt': instance.machinePurDt,
      'motor_health': instance.motorHealth,
      'flat_cutter_health': instance.flatCutterHealth,
      'bit_cutter_health': instance.bitCutterHealth,
      'owner': instance.owner,
      'firm': instance.firm,
      'keycount': instance.keyCount,
      'motorHealthname': instance.motorHealthName,
      'machine_code': instance.machineCode,
    };
