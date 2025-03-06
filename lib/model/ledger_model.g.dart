// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ledger_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LedgerModelImpl _$$LedgerModelImplFromJson(Map<String, dynamic> json) =>
    _$LedgerModelImpl(
      empCode: json['emp_code'] as String? ?? "",
      empName: json['emp_name'] as String? ?? "",
      file: json['file'] as String? ?? "",
      userId: json['user_id'] as String? ?? "",
      userName: json['user_name'] as String? ?? "",
    );

Map<String, dynamic> _$$LedgerModelImplToJson(_$LedgerModelImpl instance) =>
    <String, dynamic>{
      'emp_code': instance.empCode,
      'emp_name': instance.empName,
      'file': instance.file,
      'user_id': instance.userId,
      'user_name': instance.userName,
    };
