import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/popup_media_state.dart';
import '../error/api_error.dart';

class PopupMediaBloc extends Cubit<PopupMediaState>{
  PopupMediaBloc(this.homePageService,this.loginService) : super(PopupMediaState.initial());

  HomePageService homePageService;
  LoginService loginService;

  void init(String partId, String type)async{
    emit(PopupMediaState.loading(state.popupMediaModel));
    try{
      final token = loginService.getCurrentUser?.token;
      final list = await homePageService.getPopupMedia(token!, partId, type);
      emit(PopupMediaState.content(list));
    }on ApiError catch(error){
      emit(PopupMediaState.failed(state.popupMediaModel,  error.message));
    }
  }
}