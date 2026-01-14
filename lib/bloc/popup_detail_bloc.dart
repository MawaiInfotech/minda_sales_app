import 'package:bloc/bloc.dart';
import 'package:minda_sales/state/popup_detail_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';
import '../services/homepage_service.dart';


class PopUpDetailBloc extends Cubit<PopUpDetailState>{
  PopUpDetailBloc(this.homePageService, ): super(PopUpDetailState.initial());

  late HomePageService homePageService;
  Future<void> init(String partNo,String custCode)async{
    emit(PopUpDetailState.loading(state.popUpDetailModel));
    try{
      final popUpData = await homePageService.getPopUpDetail(token, userCode, partNo,custCode);
      emit(PopUpDetailState.content(popUpData!));
    }on ApiError catch(error){
      emit(PopUpDetailState.failed(state.popUpDetailModel,  error.message));
    }
  }
}