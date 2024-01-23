// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'find_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FindLocationModelImpl _$$FindLocationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$FindLocationModelImpl(
      address: json['address'] as String? ?? "",
      date: json['date'] as String? ?? "",
      time: json['time'] as String? ?? "",
    );

Map<String, dynamic> _$$FindLocationModelImplToJson(
        _$FindLocationModelImpl instance) =>
    <String, dynamic>{
      'address': instance.address,
      'date': instance.date,
      'time': instance.time,
    };
