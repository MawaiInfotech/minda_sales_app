// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileModelImpl _$$ProfileModelImplFromJson(Map<String, dynamic> json) =>
    _$ProfileModelImpl(
      user_name: json['user_name'] as String? ?? "",
      email_id: json['email_id'] as String? ?? "",
      mob_no: json['mob_no'] as String? ?? "",
      img: json['img'] as String? ?? "",
      user_type: json['user_type'] as String? ?? "",
      designation: json['designation'] as String? ?? "",
      reportmane_empid: json['reportmane_empid'] as String? ?? "",
      address: json['address'] as String? ?? "",
    );

Map<String, dynamic> _$$ProfileModelImplToJson(_$ProfileModelImpl instance) =>
    <String, dynamic>{
      'user_name': instance.user_name,
      'email_id': instance.email_id,
      'mob_no': instance.mob_no,
      'img': instance.img,
      'user_type': instance.user_type,
      'designation': instance.designation,
      'reportmane_empid': instance.reportmane_empid,
      'address': instance.address,
    };
