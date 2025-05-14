// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_activity_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DailyActivityModelImpl _$$DailyActivityModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DailyActivityModelImpl(
      totalVisits: json['Total_Visits'] as String? ?? "",
      totalVisitTime: json['Total_Visit_Time'] as String? ?? "",
      totalTravelTime: json['Total_Travel_Time'] as String? ?? "",
      totalWorkingHours: json['Total_Working_Hours'] as String? ?? "",
      dayStart: json['Day_Start'] as String? ?? "",
      dayEnd: json['Day_End'] as String? ?? "",
      Visit_Details: (json['Visit_Details'] as List<dynamic>?)
              ?.map((e) =>
                  DailyActivityListModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <DailyActivityListModel>[],
    );

Map<String, dynamic> _$$DailyActivityModelImplToJson(
        _$DailyActivityModelImpl instance) =>
    <String, dynamic>{
      'Total_Visits': instance.totalVisits,
      'Total_Visit_Time': instance.totalVisitTime,
      'Total_Travel_Time': instance.totalTravelTime,
      'Total_Working_Hours': instance.totalWorkingHours,
      'Day_Start': instance.dayStart,
      'Day_End': instance.dayEnd,
      'Visit_Details': instance.Visit_Details,
    };
