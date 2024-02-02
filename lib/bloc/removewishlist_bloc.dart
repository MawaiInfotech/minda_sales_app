import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/services/wishlist_service.dart';
import 'package:minda_sales/state/add_to_cart_state.dart';
import 'package:minda_sales/state/addwishlist_state.dart';
import 'package:minda_sales/state/removewishlist_state.dart';

import '../error/api_error.dart';


class RemoveWishlistBloc extends Cubit<RemoveWishlistState>{
  RemoveWishlistBloc(this.wishlistService): super(RemoveWishlistState.initial());

  WishlistService wishlistService;

  Future<void> init(Map<String, dynamic> data)async{
    try{
      emit(RemoveWishlistState.loading(state.removeWishlistModel));
      final message = await wishlistService.removeWishlist(data);
      emit(RemoveWishlistState.success(state.removeWishlistModel, message));
    }on ApiError catch(error){
      emit(RemoveWishlistState.failed(state.removeWishlistModel,  error.message));
    }
  }
}