import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/complain_history_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';

class ComplainHistoryBloc extends Cubit<ComplainHistoryState>{
  ComplainHistoryBloc(this.feedbackService, this.loginService) : super(ComplainHistoryState.initial());

  final FeedbackService feedbackService;

  LoginService loginService;

  Future<void> init(String complainType, String custCode,String status, String fromDate, String toDate)async{
    emit(ComplainHistoryState.loading(state.complainHistoryModel));
    try{

      final reportHistoryList = await feedbackService.getComplainHistoryData(token,complainType,userType, userCode, custCode, status, fromDate, toDate);
      emit(ComplainHistoryState.content(reportHistoryList));
    }on ApiError catch(error){
      emit(ComplainHistoryState.failed(state.complainHistoryModel,  error.message));
    }
  }
}