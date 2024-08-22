import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/add_complain_progress_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';


class AddComplainProgressBloc extends Cubit<AddComplainProgressState>{
  AddComplainProgressBloc(this.feedbackService): super(AddComplainProgressState.initial());

  FeedbackService feedbackService;

  Future<void> init(filePath,String complainId, String status,String remark)async{
    try{
    //  final token = loginService.getCurrentUser?.token;
      emit(AddComplainProgressState.loading(state.addComplainProgressModel));
      final message = await feedbackService.addComplainProgress(filePath,token, complainId, status, remark);
      emit(AddComplainProgressState.success(state.addComplainProgressModel, message));
    }on ApiError catch(error){
      emit(AddComplainProgressState.failed(state.addComplainProgressModel,  error.message));
    }
  }
}