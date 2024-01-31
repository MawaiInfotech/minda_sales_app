import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/services/wishlist_service.dart';
import 'package:minda_sales/state/add_to_cart_state.dart';
import 'package:minda_sales/state/addwishlist_state.dart';

import '../error/api_error.dart';


class AddWislistBloc extends Cubit<AddWislistState>{
  AddWislistBloc(this.wishlistService): super(AddWislistState.initial());

  WishlistService wishlistService;

  Future<void> init(Map<String, dynamic> data)async{
    try{
      emit(AddWislistState.loading(state.addWislistModel));
      final message = await wishlistService.addToWishlist(data);
      emit(AddWislistState.success(state.addWislistModel, message));
    }on ApiError catch(error){
      emit(AddWislistState.failed(state.addWislistModel,  error.message));
    }
  }
}