import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/pending_qty_state.dart';
import '../error/api_error.dart';

class PendingQtyBloc extends Cubit<PendingQtyState>{
  PendingQtyBloc(this.orderService,) : super(PendingQtyState.initial());

  OrderService orderService;

  void init(String custCode)async{
    emit(PendingQtyState.loading(state.pendingQtyModel));
    try{
    //  final token = loginService.getCurrentUser?.token;
    //  final userId = loginService.getCurrentUser?.userId;
      final cityList = await orderService.getPendingQtyList(token, userCode, custCode);
      emit(PendingQtyState.content(cityList));
    }on ApiError catch(error){
      emit(PendingQtyState.failed(state.pendingQtyModel,  error.message));
    }
  }
}