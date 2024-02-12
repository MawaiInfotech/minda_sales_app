import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/signup_state.dart';

import '../error/api_error.dart';


class SignupBloc extends Cubit<SignupState>{
  SignupBloc(this.loginService): super(SignupState.initial());

  LoginService loginService;

  Future<void> init(String name, String mobileNo, String email, String city, String stateName, String pinCode, String address, String busType,String password,file,file1)async{
    try{
      final token = loginService.getCurrentUser?.token;
      emit(SignupState.loading(state.signupModel));

      final message = await loginService.getSignUp(token!, name, mobileNo, email, city, stateName, pinCode, address, busType, password, file, file1);
      emit(SignupState.success(state.signupModel, message));
    }on ApiError catch(error){
      emit(SignupState.failed(state.signupModel,  error.message));
    }
  }
}