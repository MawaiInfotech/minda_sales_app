import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/cart_count_state.dart';
import '../error/api_error.dart';

class CartCountBloc extends Cubit<CartCountState>{
  CartCountBloc(this.productService,this.loginService) : super(CartCountState.initial());

  final ProductService productService;
  final LoginService loginService;

  void init( String custCode)async{
    emit(CartCountState.loading(state.cartCountModel));
    try{
      final token = loginService.getCurrentUser?.token;
      final userId = loginService.getCurrentUser?.userId;
      final cartCountData = await productService.getCartCountData(token!,userId!, custCode);
      emit(CartCountState.content(cartCountData!));
    }on ApiError catch(error){
      emit(CartCountState.failed(state.cartCountModel,  error.message));
    }
  }
}