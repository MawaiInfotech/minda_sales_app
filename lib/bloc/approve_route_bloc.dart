import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/approve_route_state.dart';

import '../error/api_error.dart';

class ApproveRouteBloc extends Cubit<ApproveRouteState>{
  ApproveRouteBloc(this.profileService,this.loginService): super(ApproveRouteState.initial());

  ProfileService profileService;
  LoginService loginService;

  Future<void> init(String routeId)async{
    try{
      final token = loginService.getCurrentUser?.token;
      emit(ApproveRouteState.loading(state.approveRouteModel));
      final message = await profileService.approveRoute(token!, routeId);
      emit(ApproveRouteState.success(state.approveRouteModel, message));
    }on ApiError catch(error){
      emit(ApproveRouteState.failed(state.approveRouteModel,  error.message));
    }
  }
}