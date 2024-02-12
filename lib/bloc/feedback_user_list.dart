import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/employee_list_state.dart';
import '../error/api_error.dart';

class FeedbackUserListBloc extends Cubit<EmployeeListState>{
  FeedbackUserListBloc(this.feedbackService,this.loginService) : super(EmployeeListState.initial());

  FeedbackService feedbackService;

  LoginService loginService;

  void init(String userType)async{
    emit(EmployeeListState.loading(state.employeeListModel));
    try{
      final token= loginService.getCurrentUser!.token;
      final userId= loginService.getCurrentUser!.userId;
      final employeeList = await feedbackService.getEmployeeList(token!, userId!,userType);
      emit(EmployeeListState.content(employeeList));
    }on ApiError catch(error){
      emit(EmployeeListState.failed(state.employeeListModel,  error.message));
    }
  }
}