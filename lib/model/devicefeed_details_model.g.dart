// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'devicefeed_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeviceFeedDetailsModelImpl _$$DeviceFeedDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DeviceFeedDetailsModelImpl(
      keyCount: json['keycount'] as String? ?? "",
      energy: json['energy'] as String? ?? "",
      runtime: json['runtime'] as String? ?? "",
      version: json['ver'] as String? ?? "",
      status: json['status'] as String? ?? "",
    );

Map<String, dynamic> _$$DeviceFeedDetailsModelImplToJson(
        _$DeviceFeedDetailsModelImpl instance) =>
    <String, dynamic>{
      'keycount': instance.keyCount,
      'energy': instance.energy,
      'runtime': instance.runtime,
      'ver': instance.version,
      'status': instance.status,
    };
