// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scan_coupon_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ScanCouponModelImpl _$$ScanCouponModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ScanCouponModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
    );

Map<String, dynamic> _$$ScanCouponModelImplToJson(
        _$ScanCouponModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
