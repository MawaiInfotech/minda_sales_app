// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_user_type_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FeedbackUserTypeModelImpl _$$FeedbackUserTypeModelImplFromJson(
        Map<String, dynamic> json) =>
    _$FeedbackUserTypeModelImpl(
      code: json['cust_grp_cd'] as String? ?? "",
      name: json['cust_grp_desc'] as String? ?? "",
    );

Map<String, dynamic> _$$FeedbackUserTypeModelImplToJson(
        _$FeedbackUserTypeModelImpl instance) =>
    <String, dynamic>{
      'cust_grp_cd': instance.code,
      'cust_grp_desc': instance.name,
    };
