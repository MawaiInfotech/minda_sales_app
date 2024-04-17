import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/cart_count_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';

class CartCountBloc extends Cubit<CartCountState>{
  CartCountBloc(this.productService,) : super(CartCountState.initial());

  final ProductService productService;
  void init( String custCode)async{
    emit(CartCountState.loading(state.cartCountModel));
    try{

      final cartCountData = await productService.getCartCountData(token,userCode, custCode);
      emit(CartCountState.content(cartCountData!));
    }on ApiError catch(error){
      emit(CartCountState.failed(state.cartCountModel,  error.message));
    }
  }
}