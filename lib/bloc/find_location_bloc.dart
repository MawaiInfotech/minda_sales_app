import 'package:bloc/bloc.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/find_location_state.dart';

import '../error/api_error.dart';


class FindLocationBloc extends Cubit<FindLocationState>{
  FindLocationBloc(this.locationService): super(FindLocationState.initial());

  LocationService locationService;


  Future<void> init(String type, file,String custCode, String custName, String remark, String remarkType, String purpose)async{
    try{
    //  final token = loginService.getCurrentUser?.token;
    //  final userId = loginService.getCurrentUser?.userId;
      emit(FindLocationState.loading(state.findLocationModel));
      final message = await locationService.getFindLocation(token, userCode, type, file,custCode,custName,remark,remarkType,purpose);
      emit(FindLocationState.success(state.findLocationModel, message));
    }on ApiError catch(error){
      emit(FindLocationState.failed(state.findLocationModel,  error.message));
    }
  }
}