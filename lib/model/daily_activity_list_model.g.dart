// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_activity_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DailyActivityListModelImpl _$$DailyActivityListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DailyActivityListModelImpl(
      srNo: json['s_no'] as String? ?? "",
      empCode: json['empcode'] as String? ?? "",
      checkIn: json['check_in'] as String? ?? "",
      checkOut: json['check_out'] as String? ?? "",
      durationMins: json['duration_mins'] as String? ?? "",
      lastVisit: json['last_visit'] as String? ?? "",
      address: json['address'] as String? ?? "",
      address1: json['address1'] as String? ?? "",
    );

Map<String, dynamic> _$$DailyActivityListModelImplToJson(
        _$DailyActivityListModelImpl instance) =>
    <String, dynamic>{
      's_no': instance.srNo,
      'empcode': instance.empCode,
      'check_in': instance.checkIn,
      'check_out': instance.checkOut,
      'duration_mins': instance.durationMins,
      'last_visit': instance.lastVisit,
      'address': instance.address,
      'address1': instance.address1,
    };
