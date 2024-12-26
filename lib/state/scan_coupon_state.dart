import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/scan_coupon_model.dart';

part 'scan_coupon_state.freezed.dart';

@freezed
class ScanCouponState with _$ScanCouponState {
  const factory ScanCouponState.loading(ScanCouponModel scanCouponModel) = _Loading;
  const factory ScanCouponState.content(ScanCouponModel scanCouponModel) = _Content;
  const factory ScanCouponState.success(ScanCouponModel scanCouponModel, String? message) = _Success;
  const factory ScanCouponState.failed( ScanCouponModel scanCouponModel, String message) = _Failed;

  factory ScanCouponState.initial() => const ScanCouponState.content(ScanCouponModel());
}