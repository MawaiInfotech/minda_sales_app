import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/order_confirm_state.dart';

import '../error/api_error.dart';


class OrderConfirmBloc extends Cubit<OrderConfirmState>{
  OrderConfirmBloc(this.productService): super(OrderConfirmState.initial());

  ProductService productService;

  Future<void> init(String token, String empCode, String custCode,String name, String address,
      String city, String stateName, String pinCode, String country)async{
    try{
      emit(OrderConfirmState.loading(state.orderConfirmModel));
      final message = await productService.orderConfirmation(token, empCode, custCode, name, address, city, stateName, pinCode, country);
      emit(OrderConfirmState.success(state.orderConfirmModel, message));
    }on ApiError catch(error){
      emit(OrderConfirmState.failed(state.orderConfirmModel,  error.message));
    }
  }
}