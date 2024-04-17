import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/complain_progress_state.dart';
import '../error/api_error.dart';

class ComplainProgressBloc extends Cubit<ComplainProgressState>{
  ComplainProgressBloc(this.feedbackService,) : super(ComplainProgressState.initial());

  FeedbackService feedbackService;

  void init(String complainId)async{
    emit(ComplainProgressState.loading(state.complainProgressModel));
    try{
    //  final token = loginService.getCurrentUser?.token;
     // final type = loginService.getCurrentUser?.userType;
      final progressList = await feedbackService.getComplainProgressData(token, complainId,userType);
      emit(ComplainProgressState.content(progressList));
    }on ApiError catch(error){
      emit(ComplainProgressState.failed(state.complainProgressModel,  error.message));
    }
  }
}