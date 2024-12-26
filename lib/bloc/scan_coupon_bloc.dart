import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/coupon_service.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/scan_coupon_state.dart';

import '../error/api_error.dart';
import '../prefbox.dart';


class ScanCouponBloc extends Cubit<ScanCouponState>{
  ScanCouponBloc(this.couponService,): super(ScanCouponState.initial());

  CouponService couponService;

  Future<void> init(String couponCode)async{
    try{
      emit(ScanCouponState.loading(state.scanCouponModel));
      final message = await couponService.scanCoupon(token, userCode, couponCode);
      emit(ScanCouponState.success(state.scanCouponModel, message));
    }on ApiError catch(error){
      emit(ScanCouponState.failed(state.scanCouponModel,  error.message));
    }
  }
}