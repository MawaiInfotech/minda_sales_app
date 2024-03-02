import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/cart_address_state.dart';

import '../error/api_error.dart';


class CartAddressBloc extends Cubit<CartAddressState>{
  CartAddressBloc(this.orderService): super(CartAddressState.initial());

  OrderService orderService;

  Future<void> init(String token, String custCode)async{
    try{
      emit(CartAddressState.loading(state.cartAddressModel));
      final message = await orderService.getAddress(token, custCode);
      emit(CartAddressState.content(message!));
    }on ApiError catch(error){
      emit(CartAddressState.failed(state.cartAddressModel,  error.message));
    }
  }
}