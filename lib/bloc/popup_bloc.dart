import 'package:bloc/bloc.dart';
import 'package:minda_sales/state/popup_state.dart';
import '../error/api_error.dart';
import '../services/homepage_service.dart';


class PopUpBloc extends Cubit<PopUpState>{
  PopUpBloc(this.homePageService): super(PopUpState.initial());

  late HomePageService homePageService;

  void init()async{
    emit(PopUpState.loading(state.popUpModel));
    try{
      final popUpData = await homePageService.getPopupData();
      emit(PopUpState.content(popUpData!));
    }on ApiError catch(error){
      emit(PopUpState.failed(state.popUpModel,  error.message));
    }
  }

}