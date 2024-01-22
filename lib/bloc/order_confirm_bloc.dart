import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/order_confirm_state.dart';

import '../error/api_error.dart';


class OrderConfirmBloc extends Cubit<OrderConfirmState>{
  OrderConfirmBloc(this.productService): super(OrderConfirmState.initial());

  ProductService productService;

  Future<void> init(String token, String empCode, String custCode)async{
    try{
      emit(OrderConfirmState.loading(state.orderConfirmModel));
      final message = await productService.orderConfirmation(token, empCode, custCode);
      emit(OrderConfirmState.success(state.orderConfirmModel, message));
    }on ApiError catch(error){
      emit(OrderConfirmState.failed(state.orderConfirmModel,  error.message));
    }
  }
}