import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/signup_address_state.dart';
import '../error/api_error.dart';

class SignupAddressBloc extends Cubit<SignupAddressState>{
  SignupAddressBloc(this.loginService) : super(SignupAddressState.initial());

  final LoginService loginService;

  void init()async{
    emit(SignupAddressState.loading(state.signupAddressModel));
    try{
      final token = loginService.getCurrentUser?.token;
      final outstandingData = await loginService.getCurrentAddress(token!);
      emit(SignupAddressState.content(outstandingData!));
    }on ApiError catch(error){
      emit(SignupAddressState.failed(state.signupAddressModel,  error.message));
    }
  }
}