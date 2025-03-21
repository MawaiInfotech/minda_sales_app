import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/state/location_details_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';
import '../services/login_service.dart';

class LocationDetailsBloc extends Cubit<LocationDetailsState>{
  LocationDetailsBloc(this.locationService,) : super(LocationDetailsState.initial());

   LocationService locationService;

  Future<void> init(String toDate, String fromDate,String custCode)async{
    emit(LocationDetailsState.loading(state.locationDetailsModel));
    try{
    //  final token = loginService.getCurrentUser?.token;
    //  final userId = loginService.getCurrentUser?.userId;
      final productList = await locationService.getLocationListData(token, userCode, toDate, fromDate, custCode);
      emit(LocationDetailsState.content(productList));
    }on ApiError catch(error){
      emit(LocationDetailsState.failed(state.locationDetailsModel,  error.message));
    }
  }
}