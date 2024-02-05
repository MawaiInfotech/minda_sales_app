import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/employee_list_state.dart';
import 'package:minda_sales/state/popup_state.dart';
import '../error/api_error.dart';

class PopUpBloc extends Cubit<PopUpState>{
  PopUpBloc(this.homePageService) : super(PopUpState.initial());

  final HomePageService homePageService;

  Future<void> init()async{
    emit(PopUpState.loading(state.popUpModel));
    try{
      final employeeList = await homePageService.getPopupData();
      emit(PopUpState.content(employeeList));
    }on ApiError catch(error){
      emit(PopUpState.failed(state.popUpModel,  error.message));
    }
  }
}