import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/submit_feedback_state.dart';

import '../error/api_error.dart';


class SubmitFeedbackBloc extends Cubit<SubmitFeedbackState>{
  SubmitFeedbackBloc(this.feedbackService,this.loginService): super(SubmitFeedbackState.initial());

  FeedbackService feedbackService;
  LoginService loginService;

  Future<void> init( String custType, String custCode, String feedback,file,file1,file2,file3)async{
    try{
      final token = loginService.getCurrentUser?.token;
      emit(SubmitFeedbackState.loading(state.submitFeedbackModel));
      final message = await feedbackService.submitFeedback(token!, custType, custCode, feedback, file, file1, file2, file3);
      emit(SubmitFeedbackState.success(state.submitFeedbackModel, message));
    }on ApiError catch(error){
      emit(SubmitFeedbackState.failed(state.submitFeedbackModel,  error.message));
    }
  }
}