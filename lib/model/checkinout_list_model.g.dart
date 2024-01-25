// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkinout_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CheckInOutListModelImpl _$$CheckInOutListModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CheckInOutListModelImpl(
      officePunch: json['officepunch'] as String? ?? "",
      address: json['address'] as String? ?? "",
      punchType: json['p_type'] as String? ?? "",
      punchTypeMain: json['p_type_main'] as String? ?? "",
    );

Map<String, dynamic> _$$CheckInOutListModelImplToJson(
        _$CheckInOutListModelImpl instance) =>
    <String, dynamic>{
      'officepunch': instance.officePunch,
      'address': instance.address,
      'p_type': instance.punchType,
      'p_type_main': instance.punchTypeMain,
    };
