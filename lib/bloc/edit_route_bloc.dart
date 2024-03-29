import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/add_market_state.dart';
import 'package:minda_sales/state/edit_route_state.dart';
import 'package:minda_sales/state/order_confirm_state.dart';

import '../error/api_error.dart';


class EditRouteBloc extends Cubit<EditRouteState>{
  EditRouteBloc(this.profileService,this.loginService): super(EditRouteState.initial());

  ProfileService profileService;
  LoginService loginService;

  Future<void> init( String routeId,  String route, String fromDate,String toDate,)async{
    try{
      final token = loginService.getCurrentUser?.token;
      emit(EditRouteState.loading(state.editRouteModel));
      final message = await profileService.editMarketRoute(token!, routeId, route, fromDate, toDate);
      emit(EditRouteState.success(state.editRouteModel, message));
    }on ApiError catch(error){
      emit(EditRouteState.failed(state.editRouteModel,  error.message));
    }
  }
}