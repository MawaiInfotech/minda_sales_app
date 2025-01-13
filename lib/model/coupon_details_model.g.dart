// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupon_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CouponDetailsModelImpl _$$CouponDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CouponDetailsModelImpl(
      id: json['id'] as String? ?? "",
      cupon_id: json['cupon_id'] as String? ?? "",
      scan_ststus: json['scan_ststus'] as String? ?? "",
      view_no: json['view_no'] as String? ?? "",
      cou_type: json['cou_type'] as String? ?? "",
      title: json['title'] as String? ?? "",
    );

Map<String, dynamic> _$$CouponDetailsModelImplToJson(
        _$CouponDetailsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cupon_id': instance.cupon_id,
      'scan_ststus': instance.scan_ststus,
      'view_no': instance.view_no,
      'cou_type': instance.cou_type,
      'title': instance.title,
    };
