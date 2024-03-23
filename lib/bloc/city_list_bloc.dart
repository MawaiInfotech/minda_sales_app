import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/city_list_state.dart';
import '../error/api_error.dart';
import '../state/cart_employee_list_state.dart';

class CityListBloc extends Cubit<CityListState>{
  CityListBloc(this.homePageService,this.loginService) : super(CityListState.initial());

   HomePageService homePageService;
   LoginService loginService;

  void init(String stateCode, String type)async{
    emit(CityListState.loading(state.cityListModel));
    try{
      final token = loginService.getCurrentUser?.token;
      final cityList = await homePageService.getCityList(token!, stateCode, type);
      emit(CityListState.content(cityList));
    }on ApiError catch(error){
      emit(CityListState.failed(state.cityListModel,  error.message));
    }
  }
}