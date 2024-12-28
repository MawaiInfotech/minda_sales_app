// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupon_pdf_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CouponPdfDownloadModeImpl _$$CouponPdfDownloadModeImplFromJson(
        Map<String, dynamic> json) =>
    _$CouponPdfDownloadModeImpl(
      status: json['status'] as String? ?? "",
      message: json['message'] as String? ?? "",
      download_url: json['download_url'] as String? ?? "",
    );

Map<String, dynamic> _$$CouponPdfDownloadModeImplToJson(
        _$CouponPdfDownloadModeImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'download_url': instance.download_url,
    };
