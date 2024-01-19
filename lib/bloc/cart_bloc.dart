import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/cart_state.dart';
import 'package:minda_sales/state/category_state.dart';
import 'package:minda_sales/state/product_list_state.dart';
import '../error/api_error.dart';

class CartBloc extends Cubit<CartState>{
  CartBloc(this.productService) : super(CartState.initial());

  final ProductService productService;

  void init(String token, String userId, String custCode)async{
    emit(CartState.loading(state.cartModel));
    try{
      final cartList = await productService.getCartList(token, userId,custCode);
      emit(CartState.content(cartList!));
    }on ApiError catch(error){
      emit(CartState.failed(state.cartModel,  error.message));
    }
  }
}