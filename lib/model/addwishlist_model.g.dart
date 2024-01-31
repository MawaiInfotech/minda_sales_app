// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'addwishlist_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AddWislistModelImpl _$$AddWislistModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AddWislistModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$AddWislistModelImplToJson(
        _$AddWislistModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
