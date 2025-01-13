import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/coupon_service.dart';
import 'package:minda_sales/state/expo_register_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';


class ExpoRegisterBloc extends Cubit<ExpoRegisterState>{
  ExpoRegisterBloc(this.couponService): super(ExpoRegisterState.initial());

  CouponService  couponService;

  Future<void> init(String phoneNumber, String city, String stateName, String email)async{
    try{
      emit(ExpoRegisterState.loading(state.expoRegisterModel));
      final message = await couponService.expoRegister(token, userCode, phoneNumber, city, stateName, email);
      emit(ExpoRegisterState.success(state.expoRegisterModel, message));
    }on ApiError catch(error){
      emit(ExpoRegisterState.failed(state.expoRegisterModel,  error.message));
    }
  }
}