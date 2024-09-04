import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/holiday_state.dart';
import '../error/api_error.dart';

class HolidayBloc extends Cubit<HolidayState>{
  HolidayBloc(this.homePageService) : super(HolidayState.initial());

  final HomePageService homePageService;

  Future<void> init()async {
    emit(HolidayState.loading(state.holidayModel));
    try {
      final holidayData = await homePageService.getHolidayData();
      emit(HolidayState.content(holidayData));
    } on ApiError catch (error) {
      emit(HolidayState.failed(state.holidayModel, error.message));
    }
  }
}