// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approve_route_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApproveRouteModelImpl _$$ApproveRouteModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ApproveRouteModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$ApproveRouteModelImplToJson(
        _$ApproveRouteModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
