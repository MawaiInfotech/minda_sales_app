import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import '../error/api_error.dart';
import '../services/iot_service.dart';
import '../state/cart_employee_list_state.dart';

class IotDealerLsListBloc extends Cubit<CartEmployeeListState>{
  IotDealerLsListBloc(this.iotService) : super(CartEmployeeListState.initial());

  final IotService iotService;

  Future<void> init( String empCode)async{
    emit(CartEmployeeListState.loading(state.cartEmployeeListModel));
    try{
      final list = await iotService.getIotDealerListData(empCode);
      emit(CartEmployeeListState.content(list));
    }on ApiError catch(error){
      emit(CartEmployeeListState.failed(state.cartEmployeeListModel,  error.message));
    }
  }

  Future<void> lsList( String dealerId)async{
    emit(CartEmployeeListState.loading(state.cartEmployeeListModel));
    try{
      final cartEmployeeList = await iotService.getIotLockSmithListData(dealerId);
      emit(CartEmployeeListState.content(cartEmployeeList));
    }on ApiError catch(error){
      emit(CartEmployeeListState.failed(state.cartEmployeeListModel,  error.message));
    }
  }
}