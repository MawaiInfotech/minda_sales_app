import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/complain_terms_model.dart';
import 'package:minda_sales/model/coupon_pdf_model.dart';

part 'coupon_pdf_state.freezed.dart';

@freezed
class CouponPdfState with _$CouponPdfState {
  const factory CouponPdfState.loading(CouponPdfDownloadModel couponPdfDownloadModel) = _Loading;
  const factory CouponPdfState.content(CouponPdfDownloadModel couponPdfDownloadModel) = _Content;
  const factory CouponPdfState.success(CouponPdfDownloadModel couponPdfDownloadModel) = _Success;
  const factory CouponPdfState.failed( CouponPdfDownloadModel couponPdfDownloadModel, String message) = _Failed;

  factory CouponPdfState.initial() => const CouponPdfState.content(CouponPdfDownloadModel());
}