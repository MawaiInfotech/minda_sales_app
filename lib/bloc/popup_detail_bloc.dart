import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/popup_detail_state.dart';
import '../error/api_error.dart';
import '../services/homepage_service.dart';


class PopUpDetailBloc extends Cubit<PopUpDetailState>{
  PopUpDetailBloc(this.homePageService, this.loginService): super(PopUpDetailState.initial());

  late HomePageService homePageService;
  late LoginService loginService;

  void init(String partNo)async{
    emit(PopUpDetailState.loading(state.popUpDetailModel));
    final token = loginService.getCurrentUser?.token;
    final userId = loginService.getCurrentUser?.userId;
    try{
      final popUpData = await homePageService.getPopUpDetail(token!, userId!, partNo);
      emit(PopUpDetailState.content(popUpData!));
    }on ApiError catch(error){
      emit(PopUpDetailState.failed(state.popUpDetailModel,  error.message));
    }
  }
}