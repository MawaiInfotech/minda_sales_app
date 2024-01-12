import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/add_to_cart_state.dart';

import '../error/api_error.dart';


class AddToCartBloc extends Cubit<AddToCartState>{
  AddToCartBloc(this.productService): super(AddToCartState.initial());

 ProductService productService;

  Future<void> init(Map<String, dynamic> data)async{
    try{
      emit(AddToCartState.loading(state.addToCartModel));
      final message = await productService.addToCart(data);
      emit(AddToCartState.success(state.addToCartModel, message));
    }on ApiError catch(error){
      emit(AddToCartState.failed(state.addToCartModel,  error.message));
    }
  }
}