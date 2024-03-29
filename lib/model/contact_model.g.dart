// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ContactModelImpl _$$ContactModelImplFromJson(Map<String, dynamic> json) =>
    _$ContactModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      address: json['address'] as String? ?? "",
      telephone: json['telephone'] as String? ?? "",
      mob: json['mob'] as String? ?? "",
      email: json['email'] as String? ?? "",
      fb_link: json['fb_link'] as String? ?? "",
      youtube_link: json['youtube_link'] as String? ?? "",
      twiter_link: json['twiter_link'] as String? ?? "",
      insta_link: json['insta_link'] as String? ?? "",
      indeed_link: json['indeed_link'] as String? ?? "",
      image_big: json['image_big'] as String? ?? "",
      marque: json['marque'] as String? ?? "",
    );

Map<String, dynamic> _$$ContactModelImplToJson(_$ContactModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'address': instance.address,
      'telephone': instance.telephone,
      'mob': instance.mob,
      'email': instance.email,
      'fb_link': instance.fb_link,
      'youtube_link': instance.youtube_link,
      'twiter_link': instance.twiter_link,
      'insta_link': instance.insta_link,
      'indeed_link': instance.indeed_link,
      'image_big': instance.image_big,
      'marque': instance.marque,
    };
