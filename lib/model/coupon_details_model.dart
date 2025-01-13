import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_details_model.g.dart';
part 'coupon_details_model.freezed.dart';

@freezed
class CouponDetailsModel with _$CouponDetailsModel{
  const factory CouponDetailsModel({
    @Default("") String id,
    @Default("") String cupon_id,
    @Default("") String scan_ststus,
    @Default("") String view_no,
    @Default("") String cou_type,
    @Default("") String title,
  }) = _CouponDetailsModel;

  factory CouponDetailsModel.fromJson(Map<String, dynamic> json) => _$CouponDetailsModelFromJson(json);
}