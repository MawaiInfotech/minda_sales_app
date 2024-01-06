import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/login_otp_state.dart';
import '../error/api_error.dart';

class LoginOTPBloc extends Cubit<LoginOtpState>{
  LoginOTPBloc(this.loginService): super(LoginOtpState.initial());

  LoginService loginService;

  Future<void> applyLeave(Map<String, dynamic> data)async{
    try{
      emit(LoginOtpState.loading(state.loginOTPModel));
      final message = await loginService.getLoginOTP(data);
      emit(LoginOtpState.success(state.loginOTPModel, message));
    }on ApiError catch(error){
      emit(LoginOtpState.failed(state.loginOTPModel,  error.message));
    }
  }
}