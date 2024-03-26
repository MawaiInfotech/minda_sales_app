import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/add_market_state.dart';
import 'package:minda_sales/state/order_confirm_state.dart';

import '../error/api_error.dart';


class AddMarketBloc extends Cubit<AddMarketState>{
  AddMarketBloc(this.profileService,this.loginService): super(AddMarketState.initial());

  ProfileService profileService;
  LoginService loginService;

  Future<void> init(String date,String toDate,String route)async{
    try{
      final token = loginService.getCurrentUser?.token;
      final empCode = loginService.getCurrentUser?.userId;
      emit(AddMarketState.loading(state.addMarketModel));
      final message = await profileService.addMarketRoute(token!, empCode!, date,toDate, route);
      emit(AddMarketState.success(state.addMarketModel, message));
    }on ApiError catch(error){
      emit(AddMarketState.failed(state.addMarketModel,  error.message));
    }
  }
}