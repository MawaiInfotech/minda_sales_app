import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/route_details_state.dart';
import '../error/api_error.dart';

class RouteDetailsBloc extends Cubit<RouteDetailsState>{
  RouteDetailsBloc(this.profileService,this.loginService) : super(RouteDetailsState.initial());

  ProfileService profileService;
  LoginService loginService;

  void init(String userId)async{
    emit(RouteDetailsState.loading(state.routeDetailsModel));
    try{
      final token = loginService.getCurrentUser?.token;
      final routeDetails = await profileService.getRouteDetails(token!, userId);
      emit(RouteDetailsState.content(routeDetails));
    }on ApiError catch(error){
      emit(RouteDetailsState.failed(state.routeDetailsModel,  error.message));
    }
  }
}