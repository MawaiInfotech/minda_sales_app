import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/add_complain_progress_state.dart';
import '../error/api_error.dart';


class AddComplainProgressBloc extends Cubit<AddComplainProgressState>{
  AddComplainProgressBloc(this.feedbackService,this.loginService): super(AddComplainProgressState.initial());

  FeedbackService feedbackService;
  LoginService loginService;

  Future<void> init(String complainId, String status,String remark)async{
    try{
      final token = loginService.getCurrentUser?.token;
      emit(AddComplainProgressState.loading(state.addComplainProgressModel));
      final message = await feedbackService.addComplainProgress(token!, complainId, status, remark);
      emit(AddComplainProgressState.success(state.addComplainProgressModel, message));
    }on ApiError catch(error){
      emit(AddComplainProgressState.failed(state.addComplainProgressModel,  error.message));
    }
  }
}