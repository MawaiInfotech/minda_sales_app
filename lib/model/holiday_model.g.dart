// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'holiday_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HolidayModelImpl _$$HolidayModelImplFromJson(Map<String, dynamic> json) =>
    _$HolidayModelImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['h_name'] as String? ?? "",
      holidayDate: json['h_date'] as String? ?? "",
      status: json['status'] as String? ?? "",
      date: json['date'] as String? ?? "",
    );

Map<String, dynamic> _$$HolidayModelImplToJson(_$HolidayModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'h_name': instance.name,
      'h_date': instance.holidayDate,
      'status': instance.status,
      'date': instance.date,
    };
