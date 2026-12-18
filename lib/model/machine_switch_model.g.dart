// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'machine_switch_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MachineSwitchModelImpl _$$MachineSwitchModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MachineSwitchModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$MachineSwitchModelImplToJson(
        _$MachineSwitchModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
