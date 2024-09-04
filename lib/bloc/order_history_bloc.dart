import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/order_history_state.dart';
import '../error/api_error.dart';

class OrderHistoryBloc extends Cubit<OrderHistoryState>{
  OrderHistoryBloc(this.orderService) : super(OrderHistoryState.initial());

  final OrderService orderService;

  Future<void> init(String token, String userId)async{
    emit(OrderHistoryState.loading(state.orderHistoryModel));
    try{
      final orderList = await orderService.getOrderHistoryData(token, userId);
      emit(OrderHistoryState.content(orderList));
    }on ApiError catch(error){
      emit(OrderHistoryState.failed(state.orderHistoryModel,  error.message));
    }
  }
}