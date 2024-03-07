import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/network_details_state.dart';
import '../error/api_error.dart';

class NetworkDetailsBloc extends Cubit<NetworkDetailsState>{
  NetworkDetailsBloc(this.homePageService,this.loginService) : super(NetworkDetailsState.initial());

  HomePageService homePageService;
  LoginService loginService;

  void init(String userType, String stateCode,String cityCode)async{
    emit(NetworkDetailsState.loading(state.networkDetailsModel));
    try{
      final token = loginService.getCurrentUser?.token;
      final networkDetailsData = await homePageService.getNetworkDetails(token!, userType, stateCode, cityCode);
      emit(NetworkDetailsState.content(networkDetailsData));
    }on ApiError catch(error){
      emit(NetworkDetailsState.failed(state.networkDetailsModel,  error.message));
    }
  }
}