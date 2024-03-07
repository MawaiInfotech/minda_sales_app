import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/cart_count_state.dart';
import '../error/api_error.dart';

class PendingQtyCountBloc extends Cubit<CartCountState>{
  PendingQtyCountBloc(this.orderService,this.loginService) : super(CartCountState.initial());

  final OrderService orderService;
  final LoginService loginService;

  void init()async{
    emit(CartCountState.loading(state.cartCountModel));
    try{
      final token = loginService.getCurrentUser?.token;
      final userId = loginService.getCurrentUser?.userId;
      final cartCountData = await orderService.getPendingOrderQtyData(token!, userId!);
      emit(CartCountState.content(cartCountData!));
    }on ApiError catch(error){
      emit(CartCountState.failed(state.cartCountModel,  error.message));
    }
  }
}