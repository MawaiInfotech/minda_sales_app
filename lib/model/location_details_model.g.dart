// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LocationDetailsModelImpl _$$LocationDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LocationDetailsModelImpl(
      officePunch: json['officepunch'] as String? ?? "",
      address: json['address'] as String? ?? "",
      punchType: json['p_type'] as String? ?? "",
      date: json['dateFormatted'] as String? ?? "",
      time: json['timeFormatted'] as String? ?? "",
      punchTypeMain: json['p_type_main'] as String? ?? "",
    );

Map<String, dynamic> _$$LocationDetailsModelImplToJson(
        _$LocationDetailsModelImpl instance) =>
    <String, dynamic>{
      'officepunch': instance.officePunch,
      'address': instance.address,
      'p_type': instance.punchType,
      'dateFormatted': instance.date,
      'timeFormatted': instance.time,
      'p_type_main': instance.punchTypeMain,
    };
