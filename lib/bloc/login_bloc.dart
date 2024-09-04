import 'package:bloc/bloc.dart';
import '../error/api_error.dart';
import '../services/login_service.dart';
import '../state/login_state.dart';

class LoginPageBloc extends Cubit<LoginState>{
  LoginPageBloc(this.loginService): super(LoginState.initial());

  final LoginService loginService;

  void init(){
    emit(LoginState.loading(state.loginModel));
    final user = loginService.getCurrentUser;
    final form = state.loginModel.copyWith(
        userId: user?.userId ?? '',
        user_pass: user?.userPass ?? ''
    );
    emit(LoginState.content(form));
  }

  void updateEmployeeCode(String employeeCode) =>  _updateAttributes(employeeCode: employeeCode);

  void updatePassword(String password) => _updateAttributes(password: password);

  void updateShouldRemeber(bool? shouldRemeber) => _updateAttributes(shouldRemember: shouldRemeber);

  void _updateAttributes({
    String? password, String? employeeCode, bool? shouldRemember}){
    emit(LoginState.loading(state.loginModel));
    final form = state.loginModel.copyWith(
        user_pass: password ?? state.loginModel.user_pass,
        userId: employeeCode ?? state.loginModel.userId,
        shouldRemember:  shouldRemember ?? state.loginModel.shouldRemember
    );
    emit(LoginState.content(form));
  }

  Future<void> logIn() async{
    _validate();
    var form = state.loginModel;
    if(form.errors.isNotEmpty) return;
    emit(LoginState.loading(form));
    try{
      await loginService.logIn(form.userId, form.user_pass, form.shouldRemember);
      emit(LoginState.success(form));
    }on ApiError catch(e){
      emit(LoginState.failed(form, e.message));
    }
  }

  _validate(){
    var form = state.loginModel;
    emit(LoginState.loading(form));

    final errors = <String, String?>{};

    if(form.userId.isEmpty){
      errors['User Code'] = 'User Code can\'t be empty';
    }if(form.user_pass.isEmpty){
      errors['password'] = 'Password can\'t be empty';
    }
    //emit(LoginState.content(form.copyWith(errors: errors)));
  }
}

