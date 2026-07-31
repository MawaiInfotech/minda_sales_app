// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeviceInfoModelImpl _$$DeviceInfoModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DeviceInfoModelImpl(
      machineStatus: json['mchinestatus'] as String? ?? "",
      motorHealthName: json['motorHealthname'] as String? ?? "",
      machineId: json['machineid'] as String? ?? "",
      serialNumber: json['serialnumber'] as String? ?? "",
      deviceFeed: json['devicefeed'] == null
          ? null
          : DeviceFeedDetailsModel.fromJson(
              json['devicefeed'] as Map<String, dynamic>),
      deviceInfo: json['information'] == null
          ? null
          : DeviceInfoDetailsModel.fromJson(
              json['information'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$DeviceInfoModelImplToJson(
        _$DeviceInfoModelImpl instance) =>
    <String, dynamic>{
      'mchinestatus': instance.machineStatus,
      'motorHealthname': instance.motorHealthName,
      'machineid': instance.machineId,
      'serialnumber': instance.serialNumber,
      'devicefeed': instance.deviceFeed,
      'information': instance.deviceInfo,
    };
