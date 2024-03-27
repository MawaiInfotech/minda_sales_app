import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/submit_complain_state.dart';

import '../error/api_error.dart';


class SubmitComplainBloc extends Cubit<SubmitComplainState>{
  SubmitComplainBloc(this.feedbackService,this.loginService): super(SubmitComplainState.initial());

  FeedbackService feedbackService;
  LoginService loginService;

  Future<void> init( String custType, String custCode, String feedback,String type, String machineName, String serialNo,file,file1,file2,file3)async{
    try{
      final token = loginService.getCurrentUser?.token;
      final userId = loginService.getCurrentUser?.userId;
      emit(SubmitComplainState.loading(state.submitComplainModel));
      final message = await feedbackService.submitComplain(token!, userId!, custType, custCode, feedback,type,serialNo,machineName, file, file1, file2, file3);
      emit(SubmitComplainState.success(state.submitComplainModel, message));
    }on ApiError catch(error){
      emit(SubmitComplainState.failed(state.submitComplainModel,  error.message));
    }
  }
}