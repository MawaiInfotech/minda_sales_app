import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/services/wishlist_service.dart';
import 'package:minda_sales/state/wl_employee_list_state.dart';
import '../error/api_error.dart';
import '../state/cart_employee_list_state.dart';

class WlEmployeeListBloc extends Cubit<WlEmployeeListState>{
  WlEmployeeListBloc(this.wishlistService, this.loginService) : super(WlEmployeeListState.initial());

  final WishlistService wishlistService;

  final LoginService loginService;

  void init()async{
    emit(WlEmployeeListState.loading(state.wlEmployeeListModel));
    try{
      final token = loginService.getCurrentUser?.token;
      final userId = loginService.getCurrentUser?.userId;
      final wlEmployeeList = await wishlistService.getWishListEmployeeListData(token!, userId!);
      emit(WlEmployeeListState.content(wlEmployeeList));
    }on ApiError catch(error){
      emit(WlEmployeeListState.failed(state.wlEmployeeListModel,  error.message));
    }
  }
}