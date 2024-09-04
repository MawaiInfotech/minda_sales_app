import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/event_state.dart';
import 'package:minda_sales/state/popup_media_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';

class EventBloc extends Cubit<EventState>{
  EventBloc(this.homePageService,) : super(EventState.initial());

  HomePageService homePageService;

  Future<void> init(String date)async{
    emit(EventState.loading(state.eventModel));
    try{
    //  final token = loginService.getCurrentUser?.token;
      final list = await homePageService.getEventList(token, date);
      emit(EventState.content(list));
    }on ApiError catch(error){
      emit(EventState.failed(state.eventModel,  error.message));
    }
  }
}