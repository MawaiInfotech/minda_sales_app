import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/popup_detail_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';
import '../services/homepage_service.dart';


class PopUpDetailBloc extends Cubit<PopUpDetailState>{
  PopUpDetailBloc(this.homePageService, ): super(PopUpDetailState.initial());

  late HomePageService homePageService;
  void init(String partNo)async{
    emit(PopUpDetailState.loading(state.popUpDetailModel));
    try{
      final popUpData = await homePageService.getPopUpDetail(token, userCode, partNo);
      emit(PopUpDetailState.content(popUpData!));
    }on ApiError catch(error){
      emit(PopUpDetailState.failed(state.popUpDetailModel,  error.message));
    }
  }
}