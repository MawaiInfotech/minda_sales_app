import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/coupon_service.dart';
import 'package:minda_sales/services/login_service.dart';
import '../error/api_error.dart';
import '../state/coupon_detail_state.dart';

class CouponDetailsBloc extends Cubit<CouponDetailsState>{
  CouponDetailsBloc(this.couponService, this.loginService) : super(CouponDetailsState.initial());

  CouponService couponService;
  LoginService loginService;

  Future<void> init()async{
    emit(CouponDetailsState.loading(state.couponDetails));
    try{
      final employeeList = await couponService.getCouponDetailsData(token, userCode);
      emit(CouponDetailsState.content(employeeList));
    }on ApiError catch(error){
      emit(CouponDetailsState.failed(state.couponDetails,  error.message));
    }
  }
}