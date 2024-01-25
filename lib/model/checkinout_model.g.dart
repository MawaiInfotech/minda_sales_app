// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkinout_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CheckInOutModelImpl _$$CheckInOutModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CheckInOutModelImpl(
      type: json['type'] as String? ?? "",
      data: (json['data'] as List<dynamic>?)
              ?.map((e) =>
                  CheckInOutListModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CheckInOutListModel>[],
    );

Map<String, dynamic> _$$CheckInOutModelImplToJson(
        _$CheckInOutModelImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'data': instance.data,
    };
