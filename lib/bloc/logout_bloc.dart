import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/logout_state.dart';

import '../error/api_error.dart';
import '../prefbox.dart';


class LogoutBloc extends Cubit<LogoutState>{
  LogoutBloc(this.loginService): super(LogoutState.initial());

  LoginService loginService;

  Future<void> init()async{
    try{
      emit(LogoutState.loading(state.logoutModel));

      final message = await loginService.logout(token, userCode);
      emit(LogoutState.success(state.logoutModel, message));
    }on ApiError catch(error){
      emit(LogoutState.failed(state.logoutModel,  error.message));
    }
  }
}