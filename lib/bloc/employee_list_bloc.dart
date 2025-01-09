import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/employee_list_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';

class EmployeeListBloc extends Cubit<EmployeeListState>{
  EmployeeListBloc(this.productService) : super(EmployeeListState.initial());

  final ProductService productService;

  Future<void> init(String type)async{
    emit(EmployeeListState.loading(state.employeeListModel));
    try{
      final employeeList = await productService.getEmployeeListData(token, userCode, type);
      emit(EmployeeListState.content(employeeList));
    }on ApiError catch(error){
      emit(EmployeeListState.failed(state.employeeListModel,  error.message));
    }
  }
}