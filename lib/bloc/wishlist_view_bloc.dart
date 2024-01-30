import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/wishlist_service.dart';
import 'package:minda_sales/state/wishlist_view_state.dart';
import '../error/api_error.dart';

class WishlistViewBloc extends Cubit<WishlistViewState>{
  WishlistViewBloc(this.wishlistService, this.loginService) : super(WishlistViewState.initial());

  final WishlistService wishlistService;
  final LoginService loginService;

  void init(String catCode)async{
    emit(WishlistViewState.loading(state.wishlistViewState));
    final token = loginService.getCurrentUser?.token;
    final userId = loginService.getCurrentUser?.userId;
    try{
      final subCategoryData = await wishlistService.getWishlistData(token!,userId!,catCode);
      emit(WishlistViewState.content(subCategoryData));
    }on ApiError catch(error){
      emit(WishlistViewState.failed(state.wishlistViewState,  error.message));
    }
  }


}