import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/employee_list_state.dart';
import '../error/api_error.dart';

class PoEmployeeListBloc extends Cubit<EmployeeListState>{
  PoEmployeeListBloc(this.orderService) : super(EmployeeListState.initial());

  OrderService orderService;

  Future<void> init()async{
    emit(EmployeeListState.loading(state.employeeListModel));
    try{

      final employeeList = await orderService.getPendingOrderEmployeeList(token, userCode, userType);
      emit(EmployeeListState.content(employeeList));
    }on ApiError catch(error){
      emit(EmployeeListState.failed(state.employeeListModel,  error.message));
    }
  }
}