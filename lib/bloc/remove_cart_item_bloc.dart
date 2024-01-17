import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/remove_cart_item_state.dart';

import '../error/api_error.dart';


class RemoveCartItemBloc extends Cubit<RemoveCartItemState>{
  RemoveCartItemBloc(this.productService): super(RemoveCartItemState.initial());

  ProductService productService;

  Future<void> init(String token, String userId, String cartId)async{
    try{
      emit(RemoveCartItemState.loading(state.removeCartItemModel));
      final message = await productService.removeCartItem(token, userId, cartId);
      emit(RemoveCartItemState.success(state.removeCartItemModel, message));
    }on ApiError catch(error){
      emit(RemoveCartItemState.failed(state.removeCartItemModel,  error.message));
    }
  }
}