import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/state/daily_activity_state.dart';
import '../error/api_error.dart';

class DailyActivityBloc extends Cubit<DailyActivityState>{
  DailyActivityBloc(this.locationService) : super(DailyActivityState.initial());

  final LocationService locationService;

  Future<void> init(String token, String custCode, String date,)async{
    emit(DailyActivityState.loading(state.dailyActivityModel));
    try{
      final cartList = await locationService.getDailyActivityData(token,custCode,date);
      emit(DailyActivityState.content(cartList!));
    }on ApiError catch(error){
      emit(DailyActivityState.failed(state.dailyActivityModel,  error.message));
    }
  }
}