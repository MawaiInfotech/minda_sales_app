// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_info_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeviceInfoDetailsModelImpl _$$DeviceInfoDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DeviceInfoDetailsModelImpl(
      machineType: json['machine_type'] as String? ?? "",
      userId: json['user_id'] as String? ?? "",
      dealerId: json['deller_id'] as String? ?? "",
      machineSlno: json['machine_slno'] as String? ?? "",
      motorHealth: json['motor_health'] as String? ?? "",
      userName: json['user_name'] as String? ?? "",
      userCity: json['user_city'] as String? ?? "",
      dealerName: json['deller_name'] as String? ?? "",
    );

Map<String, dynamic> _$$DeviceInfoDetailsModelImplToJson(
        _$DeviceInfoDetailsModelImpl instance) =>
    <String, dynamic>{
      'machine_type': instance.machineType,
      'user_id': instance.userId,
      'deller_id': instance.dealerId,
      'machine_slno': instance.machineSlno,
      'motor_health': instance.motorHealth,
      'user_name': instance.userName,
      'user_city': instance.userCity,
      'deller_name': instance.dealerName,
    };
