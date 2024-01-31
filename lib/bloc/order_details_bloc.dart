import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/order_details_state.dart';
import '../error/api_error.dart';

class OrderDetailsBloc extends Cubit<OrderDetailsState>{
  OrderDetailsBloc(this.orderService) : super(OrderDetailsState.initial());

  final OrderService orderService;

  Future<void> init(String token, String orderId)async{
    emit(OrderDetailsState.loading(state.orderDetailsModel));
    try{
      final orderDetailsList = await orderService.getOrderDetailsList(token, orderId);
      emit(OrderDetailsState.content(orderDetailsList!));
    }on ApiError catch(error){
      emit(OrderDetailsState.failed(state.orderDetailsModel,  error.message));
    }
  }
}