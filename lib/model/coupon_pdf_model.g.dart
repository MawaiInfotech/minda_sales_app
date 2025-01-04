// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupon_pdf_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CouponPdfDownloadModelImpl _$$CouponPdfDownloadModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CouponPdfDownloadModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      download_url: json['download_url'] as String? ?? "",
    );

Map<String, dynamic> _$$CouponPdfDownloadModelImplToJson(
        _$CouponPdfDownloadModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'download_url': instance.download_url,
    };
