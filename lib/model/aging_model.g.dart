// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aging_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AgingModelImpl _$$AgingModelImplFromJson(Map<String, dynamic> json) =>
    _$AgingModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      firm: json['firm'] as String? ?? "",
      range_0_60: json['range_0_60'] as String? ?? "",
      range_61_90: json['range_61_90'] as String? ?? "",
      range_91_120: json['range_91_120'] as String? ?? "",
      range_121_150: json['range_121_150'] as String? ?? "",
      range_151_180: json['range_151_180'] as String? ?? "",
      range_181_210: json['range_181_210'] as String? ?? "",
      range_211_240: json['range_211_240'] as String? ?? "",
      range_241_300: json['range_241_300'] as String? ?? "",
      range_301_360: json['range_301_360'] as String? ?? "",
      range_361_720: json['range_361_720'] as String? ?? "",
      range_720: json['range_720'] as String? ?? "",
      date: json['date'] as String? ?? "",
      total: json['total'] as String? ?? "",
    );

Map<String, dynamic> _$$AgingModelImplToJson(_$AgingModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'firm': instance.firm,
      'range_0_60': instance.range_0_60,
      'range_61_90': instance.range_61_90,
      'range_91_120': instance.range_91_120,
      'range_121_150': instance.range_121_150,
      'range_151_180': instance.range_151_180,
      'range_181_210': instance.range_181_210,
      'range_211_240': instance.range_211_240,
      'range_241_300': instance.range_241_300,
      'range_301_360': instance.range_301_360,
      'range_361_720': instance.range_361_720,
      'range_720': instance.range_720,
      'date': instance.date,
      'total': instance.total,
    };
