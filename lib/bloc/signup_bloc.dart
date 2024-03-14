import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/signup_state.dart';

import '../error/api_error.dart';


class SignupBloc extends Cubit<SignupState>{
  SignupBloc(this.loginService): super(SignupState.initial());

  LoginService loginService;

  Future<void> init(String token, String userId, String name, String mobileNo, String email, String city, String stateName, String pinCode, String address, String busType,String shopName,String password,String remark,String currentAdd,file,file1)async{
    try{

      emit(SignupState.loading(state.signupModel));

      final message = await loginService.getSignUp(token, userId, name, mobileNo, email, city, stateName, pinCode, address, busType,shopName, password,remark,currentAdd, file, file1);
      emit(SignupState.success(state.signupModel, message));
    }on ApiError catch(error){
      emit(SignupState.failed(state.signupModel,  error.message));
    }
  }
}