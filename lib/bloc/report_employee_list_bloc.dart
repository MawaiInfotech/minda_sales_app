import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/report_employee_list_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';

class ReportEmployeeListBloc extends Cubit<ReportEmployeeListState>{
  ReportEmployeeListBloc(this.locationService,) : super(ReportEmployeeListState.initial());

  final LocationService locationService;
  void init()async{
    emit(ReportEmployeeListState.loading(state.reportEmployeeListModel));
    try{
     // final token = loginService.getCurrentUser?.token;
     // final userId = loginService.getCurrentUser?.userId;
      final employeeList = await locationService.getEmployeeListData(token, userCode);
      emit(ReportEmployeeListState.content(employeeList));
    }on ApiError catch(error){
      emit(ReportEmployeeListState.failed(state.reportEmployeeListModel,  error.message));
    }
  }
}