import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/state/checkinout_state.dart';
import 'package:minda_sales/state/day_checkinout_state.dart';
import '../error/api_error.dart';

class DayCheckInOutBloc extends Cubit<DayCheckInOutState>{
  DayCheckInOutBloc(this.locationService) : super(DayCheckInOutState.initial());

  final LocationService locationService;

  Future<void> init()async{
    emit(DayCheckInOutState.loading(state.dayCheckInOutModel));
    try{
      final data = await locationService.getDayCheckInOutData(token, userCode);
      emit(DayCheckInOutState.content(data!));
    }on ApiError catch(error){
      emit(DayCheckInOutState.failed(state.dayCheckInOutModel,  error.message));
    }
  }
}