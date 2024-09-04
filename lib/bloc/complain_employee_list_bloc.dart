import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/login_service.dart';
import '../error/api_error.dart';
import '../prefbox.dart';
import '../state/complain_employee_list_state.dart';

class ComplainEmployeeListBloc extends Cubit<ComplainEmployeeListState>{
  ComplainEmployeeListBloc(this.feedbackService,this.loginService) : super(ComplainEmployeeListState.initial());

  final FeedbackService feedbackService;
  final LoginService loginService;

  Future<void> init()async{
    emit(ComplainEmployeeListState.loading(state.complainEmployeeListModel));
    try{
    //  final token = loginService.getCurrentUser?.token;
    //  final userId = loginService.getCurrentUser?.userId;
      final employeeList = await feedbackService.getComplainEmployeeListData(token, userCode);
      emit(ComplainEmployeeListState.content(employeeList));
    }on ApiError catch(error){
      emit(ComplainEmployeeListState.failed(state.complainEmployeeListModel,  error.message));
    }
  }
}