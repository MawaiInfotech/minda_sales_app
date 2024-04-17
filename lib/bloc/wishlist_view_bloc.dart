import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/wishlist_service.dart';
import 'package:minda_sales/state/wishlist_view_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';

class WishlistViewBloc extends Cubit<WishlistViewState>{
  WishlistViewBloc(this.wishlistService,) : super(WishlistViewState.initial());

  final WishlistService wishlistService;

  void init(String catCode)async{
    emit(WishlistViewState.loading(state.wishlistViewState));
    try{
      final subCategoryData = await wishlistService.getWishlistData(token,userCode,catCode);
      emit(WishlistViewState.content(subCategoryData));
    }on ApiError catch(error){
      emit(WishlistViewState.failed(state.wishlistViewState,  error.message));
    }
  }


}