// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complain_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ComplainHistoryModelImpl _$$ComplainHistoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ComplainHistoryModelImpl(
      token: json['token'] as String? ?? "",
      customerCode: json['cust_code'] as String? ?? "",
      name: json['name'] as String? ?? "",
      customerType: json['cust_type'] as String? ?? "",
      remark: json['remark'] as String? ?? "",
      status: json['status'] as String? ?? "",
      date: json['date'] as String? ?? "",
      image1: json['image1'] as String? ?? "",
      image2: json['image2'] as String? ?? "",
      image3: json['image3'] as String? ?? "",
      image4: json['image4'] as String? ?? "",
    );

Map<String, dynamic> _$$ComplainHistoryModelImplToJson(
        _$ComplainHistoryModelImpl instance) =>
    <String, dynamic>{
      'token': instance.token,
      'cust_code': instance.customerCode,
      'name': instance.name,
      'cust_type': instance.customerType,
      'remark': instance.remark,
      'status': instance.status,
      'date': instance.date,
      'image1': instance.image1,
      'image2': instance.image2,
      'image3': instance.image3,
      'image4': instance.image4,
    };
