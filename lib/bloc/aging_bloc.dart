import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/aging_state.dart';
import '../error/api_error.dart';

class AgingBloc extends Cubit<AgingState>{
  AgingBloc(this.homePageService) : super(AgingState.initial());

  final HomePageService homePageService;

  Future<void> init(String custCode)async{
    emit(AgingState.loading(state.agingModel));
    try{
      //  final token = loginService.getCurrentUser?.token;
      //  final userId = loginService.getCurrentUser?.userId;
      final agingData = await homePageService.getAgingData(token, custCode);
      emit(AgingState.content(agingData));
    }on ApiError catch(error){
      emit(AgingState.failed(state.agingModel,  error.message));
    }
  }
}