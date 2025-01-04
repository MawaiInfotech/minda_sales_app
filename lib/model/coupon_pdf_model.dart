import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_pdf_model.g.dart';
part 'coupon_pdf_model.freezed.dart';

@freezed
class CouponPdfDownloadModel with _$CouponPdfDownloadModel{
  const factory CouponPdfDownloadModel({
    @Default(false) bool status,
    @Default("") String message,
    @Default("") String download_url,

  }) = _CouponPdfDownloadModel;

  factory CouponPdfDownloadModel.fromJson(Map<String, dynamic> json) => _$CouponPdfDownloadModelFromJson(json);
}