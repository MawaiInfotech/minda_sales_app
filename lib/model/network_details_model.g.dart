// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NetworkDetailsModelImpl _$$NetworkDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$NetworkDetailsModelImpl(
      name: json['name'] as String? ?? "",
      firm: json['firm'] as String? ?? "",
      mobNo: json['mob_no'] as String? ?? "",
      subType: json['sub_type'] as String? ?? "",
      address: json['address'] as String? ?? "",
    );

Map<String, dynamic> _$$NetworkDetailsModelImplToJson(
        _$NetworkDetailsModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'firm': instance.firm,
      'mob_no': instance.mobNo,
      'sub_type': instance.subType,
      'address': instance.address,
    };
