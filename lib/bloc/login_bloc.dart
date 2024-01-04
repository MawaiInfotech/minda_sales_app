import 'package:bloc/bloc.dart';
import '../error/api_error.dart';
import '../services/login_service.dart';
import '../state/login_state.dart';

class LoginPageBloc extends Cubit<LoginState>{
  LoginPageBloc(this.loginService): super(LoginState.initial());

  final LoginService loginService;

  void logIn(String userCode, String password) async{
   // _validate();
    var form = state.loginModel;
    emit(LoginState.loading(form));
    try{
      final message = await loginService.logIn(userCode, password);
      emit(LoginState.success(state.loginModel, message));
    }on ApiError catch(e){
      emit(LoginState.failed(form, e.message));
    }
  }

  // _validate(){
  //   var form = state.loginModel;
  //   emit(LoginState.loading(form));
  //
  //   final errors = <String, String?>{};
  //
  //   if(form.employeeCode!.isEmpty){
  //     errors['User Code'] = 'User Code can\'t be empty';
  //   }if(form.password!.isEmpty){
  //     errors['password'] = 'Password can\'t be empty';
  //   }
  //   //emit(LoginState.content(form.copyWith(errors: errors)));
  // }
}

