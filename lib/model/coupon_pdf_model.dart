import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_pdf_model.g.dart';
part 'coupon_pdf_model.freezed.dart';

@freezed
class CouponPdfDownloadMode with _$CouponPdfDownloadMode{
  const factory CouponPdfDownloadMode({
    @Default("") String status,
    @Default("") String message,
    @Default("") String download_url,

  }) = _CouponPdfDownloadMode;

  factory CouponPdfDownloadMode.fromJson(Map<String, dynamic> json) => _$CouponPdfDownloadModeFromJson(json);
}