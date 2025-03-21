import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/state/add_complain_progress_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';


class AddComplainProgressBloc extends Cubit<AddComplainProgressState>{
  AddComplainProgressBloc(this.feedbackService): super(AddComplainProgressState.initial());

  FeedbackService feedbackService;

  Future<void> init(filePath,file,String complainId, String status,String remark, String visible)async{
    try{
    //  final token = loginService.getCurrentUser?.token;
      emit(AddComplainProgressState.loading(state.addComplainProgressModel));
      final message = await feedbackService.addComplainProgress(filePath,file,token, complainId, status, remark,visible);
      emit(AddComplainProgressState.success(state.addComplainProgressModel, message));
    }on ApiError catch(error){
      emit(AddComplainProgressState.failed(state.addComplainProgressModel,  error.message));
    }
  }

  Future<void> init1(filePath,String img,String complainId, String status,String remark, String visible)async{
    try{
      //  final token = loginService.getCurrentUser?.token;
      emit(AddComplainProgressState.loading(state.addComplainProgressModel));
      final message = await feedbackService.addComplainProgress1(filePath,img,token, complainId, status, remark,visible);
      emit(AddComplainProgressState.success(state.addComplainProgressModel, message));
    }on ApiError catch(error){
      emit(AddComplainProgressState.failed(state.addComplainProgressModel,  error.message));
    }
  }
}