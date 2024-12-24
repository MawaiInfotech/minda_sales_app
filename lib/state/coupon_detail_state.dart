import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/coupon_details_model.dart';

part 'coupon_detail_state.freezed.dart';

@freezed
class CouponDetailsState with _$CouponDetailsState {
  const factory CouponDetailsState.loading(List<CouponDetailsModel> couponDetails) =_Loading;
  const factory CouponDetailsState.content(List<CouponDetailsModel> couponDetails) =_Content;
  const factory CouponDetailsState.success(List<CouponDetailsModel> couponDetails) =_Success;
  const factory CouponDetailsState.failed(List<CouponDetailsModel> couponDetails, message) = _Failed;

  factory CouponDetailsState.initial() => const CouponDetailsState.content([]);
}
