// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EventModelImpl _$$EventModelImplFromJson(Map<String, dynamic> json) =>
    _$EventModelImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      time: json['time'] as String? ?? "",
      date: json['date'] as String? ?? "",
      title: json['title'] as String? ?? "",
      link: json['link'] as String? ?? "",
      status: json['status'] as String? ?? "",
      roomId: json['room_id'] as String? ?? "",
      roomPass: json['room_pass'] as String? ?? "",
      endTime: json['time_to'] as String? ?? "",
      day: json['day'] as String? ?? "",
      imagePath: json['image_path'] as String? ?? "",
    );

Map<String, dynamic> _$$EventModelImplToJson(_$EventModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'time': instance.time,
      'date': instance.date,
      'title': instance.title,
      'link': instance.link,
      'status': instance.status,
      'room_id': instance.roomId,
      'room_pass': instance.roomPass,
      'time_to': instance.endTime,
      'day': instance.day,
      'image_path': instance.imagePath,
    };
