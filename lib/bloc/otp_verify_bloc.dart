import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/forget_password_service.dart';
import 'package:minda_sales/state/otp_verify_state.dart';

import '../error/api_error.dart';


class OtpVerifyBloc extends Cubit<OtpVerifyState>{
  OtpVerifyBloc(this.forgetPasswordService): super(OtpVerifyState.initial());

  ForgetPasswordService forgetPasswordService;

  Future<void> init(String userId,String otp)async{
    try{
      emit(OtpVerifyState.loading(state.otpVerifyModel));
      final message = await forgetPasswordService.otpVerify(userId, otp);
      emit(OtpVerifyState.success(state.otpVerifyModel, message));
    }on ApiError catch(error){
      emit(OtpVerifyState.failed(state.otpVerifyModel,  error.message));
    }
  }
}