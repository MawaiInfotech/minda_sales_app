import 'package:freezed_annotation/freezed_annotation.dart';

part 'scan_coupon_model.g.dart';
part 'scan_coupon_model.freezed.dart';

@freezed
class ScanCouponModel with _$ScanCouponModel{
  const factory ScanCouponModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _ScanCouponModel;

  factory ScanCouponModel.fromJson(Map<String, dynamic> json) => _$ScanCouponModelFromJson(json);
}