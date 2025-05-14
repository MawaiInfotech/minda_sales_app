// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_checkinout_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DayCheckInOutModelImpl _$$DayCheckInOutModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DayCheckInOutModelImpl(
      type: json['type'] as String? ?? "",
      date: json['date'] as String? ?? "",
      startTime: json['time'] as String? ?? "",
      startAddress: json['address'] as String? ?? "",
      endTime: json['time1'] as String? ?? "",
      endAddress: json['address1'] as String? ?? "",
    );

Map<String, dynamic> _$$DayCheckInOutModelImplToJson(
        _$DayCheckInOutModelImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'date': instance.date,
      'time': instance.startTime,
      'address': instance.startAddress,
      'time1': instance.endTime,
      'address1': instance.endAddress,
    };
