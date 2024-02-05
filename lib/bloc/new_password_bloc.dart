import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/forget_password_service.dart';
import 'package:minda_sales/state/new_password_state.dart';

import '../error/api_error.dart';


class NewPasswordBloc extends Cubit<NewPasswordState>{
  NewPasswordBloc(this.forgetPasswordService): super(NewPasswordState.initial());

  ForgetPasswordService forgetPasswordService;

  Future<void> init(String userId, String password, String confPassword)async{
    try{
      emit(NewPasswordState.loading(state.newPasswordModel));
      final message = await forgetPasswordService.updatePassword(userId, password, confPassword);
      emit(NewPasswordState.success(state.newPasswordModel, message));
    }on ApiError catch(error){
      emit(NewPasswordState.failed(state.newPasswordModel,  error.message));
    }
  }
}