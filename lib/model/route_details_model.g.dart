// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'route_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RouteDetailsModelImpl _$$RouteDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RouteDetailsModelImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      empId: json['emp_id'] as String? ?? "",
      fromDate: json['fr_date'] as String? ?? "",
      route: json['route'] as String? ?? "",
      toDate: json['to_date'] as String? ?? "",
      editStatus: json['editstatus'] as String? ?? "",
    );

Map<String, dynamic> _$$RouteDetailsModelImplToJson(
        _$RouteDetailsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'emp_id': instance.empId,
      'fr_date': instance.fromDate,
      'route': instance.route,
      'to_date': instance.toDate,
      'editstatus': instance.editStatus,
    };
