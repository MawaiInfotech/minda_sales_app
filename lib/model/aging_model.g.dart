// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aging_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AgingModelImpl _$$AgingModelImplFromJson(Map<String, dynamic> json) =>
    _$AgingModelImpl(
      firm: json['firm'] as String? ?? "",
      range_0_30: json['range_0_30'] as String? ?? "",
      range_31_60: json['range_31_60'] as String? ?? "",
      range_61_90: json['range_61_90'] as String? ?? "",
      range_91_120: json['range_91_120'] as String? ?? "",
      date: json['date'] as String? ?? "",
      total: json['total'] as String? ?? "",
    );

Map<String, dynamic> _$$AgingModelImplToJson(_$AgingModelImpl instance) =>
    <String, dynamic>{
      'firm': instance.firm,
      'range_0_30': instance.range_0_30,
      'range_31_60': instance.range_31_60,
      'range_61_90': instance.range_61_90,
      'range_91_120': instance.range_91_120,
      'date': instance.date,
      'total': instance.total,
    };
