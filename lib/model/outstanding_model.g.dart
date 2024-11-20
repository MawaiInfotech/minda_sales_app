// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outstanding_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OutstandingModelImpl _$$OutstandingModelImplFromJson(
        Map<String, dynamic> json) =>
    _$OutstandingModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      data: (json['data'] as num?)?.toInt() ?? 0,
      firm: json['firm'] as String? ?? "",
      outstanding: json['outstanding'] as String? ?? "",
      invoice: json['invoice'] as String? ?? "",
      payment: json['payment'] as String? ?? "",
      avl_limit: json['avl_limit'] as String? ?? "",
      remark: json['remark'] as String? ?? "",
      date: json['date'] as String? ?? "",
      status_t: json['status_t'] as String? ?? "",
    );

Map<String, dynamic> _$$OutstandingModelImplToJson(
        _$OutstandingModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
      'firm': instance.firm,
      'outstanding': instance.outstanding,
      'invoice': instance.invoice,
      'payment': instance.payment,
      'avl_limit': instance.avl_limit,
      'remark': instance.remark,
      'date': instance.date,
      'status_t': instance.status_t,
    };
