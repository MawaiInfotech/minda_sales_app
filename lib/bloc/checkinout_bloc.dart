import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/state/checkinout_state.dart';
import '../error/api_error.dart';

class CheckInOutBloc extends Cubit<CheckInOutState>{
  CheckInOutBloc(this.locationService) : super(CheckInOutState.initial());

  final LocationService locationService;

  Future<void> init(String token, String userId)async{
    emit(CheckInOutState.loading(state.checkInOutModel));
    try{
      final attendanceList = await locationService.getAttendanceList(token, userId);
      emit(CheckInOutState.content(attendanceList!));
    }on ApiError catch(error){
      emit(CheckInOutState.failed(state.checkInOutModel,  error.message));
    }
  }
}