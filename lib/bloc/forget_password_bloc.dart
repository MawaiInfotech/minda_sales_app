import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/forget_password_service.dart';
import 'package:minda_sales/state/forget_password_state.dart';

import '../error/api_error.dart';


class ForgetPasswordBloc extends Cubit<ForgetPasswordState>{
  ForgetPasswordBloc(this.forgetPasswordService): super(ForgetPasswordState.initial());

  ForgetPasswordService forgetPasswordService;

  Future<void> init(String userId)async{
    try{
      emit(ForgetPasswordState.loading(state.forgetPasswordModel));
      final message = await forgetPasswordService.forgetPassword(userId);
      emit(ForgetPasswordState.success(state.forgetPasswordModel, message));
    }on ApiError catch(error){
      emit(ForgetPasswordState.failed(state.forgetPasswordModel,  error.message));
    }
  }
}