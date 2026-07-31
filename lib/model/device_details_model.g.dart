// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeviceDetailsModelImpl _$$DeviceDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DeviceDetailsModelImpl(
      id: json['id'] as String? ?? "",
      deviceId: json['deviceid'] as String? ?? "",
      status: json['status'] as String? ?? "",
      keycount: json['keycount'] as String? ?? "",
      runtime: json['runtime'] as String? ?? "",
      bitcut: json['bitcut'] as String? ?? "",
      flatcut: json['flatcut'] as String? ?? "",
      singleside: json['singleside'] as String? ?? "",
      doubleside: json['doubleside'] as String? ?? "",
      version: json['ver'] as String? ?? "",
      energy: json['energy'] as String? ?? "",
      rssi: json['rssi'] as String? ?? "",
      current: json['current'] as String? ?? "",
      power: json['power'] as String? ?? "",
      payload: json['payload'] as String? ?? "",
      flat_cutter_health: json['flat_cutter_health'] as String? ?? "",
      bit_cutter_health: json['bit_cutter_health'] as String? ?? "",
    );

Map<String, dynamic> _$$DeviceDetailsModelImplToJson(
        _$DeviceDetailsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deviceid': instance.deviceId,
      'status': instance.status,
      'keycount': instance.keycount,
      'runtime': instance.runtime,
      'bitcut': instance.bitcut,
      'flatcut': instance.flatcut,
      'singleside': instance.singleside,
      'doubleside': instance.doubleside,
      'ver': instance.version,
      'energy': instance.energy,
      'rssi': instance.rssi,
      'current': instance.current,
      'power': instance.power,
      'payload': instance.payload,
      'flat_cutter_health': instance.flat_cutter_health,
      'bit_cutter_health': instance.bit_cutter_health,
    };
