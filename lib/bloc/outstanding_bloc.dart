import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/outstanding_state.dart';
import '../error/api_error.dart';

class OutstandingBloc extends Cubit<OutstandingState>{
  OutstandingBloc(this.homePageService) : super(OutstandingState.initial());

  final HomePageService homePageService;

  Future<void> init(String custCode)async{
    emit(OutstandingState.loading(state.outstandingModel));
    try{
    //  final token = loginService.getCurrentUser?.token;
    //  final userId = loginService.getCurrentUser?.userId;
      final outstandingData = await homePageService.getOutStandingData(token, userCode,custCode);
      emit(OutstandingState.content(outstandingData!));
    }on ApiError catch(error){
      emit(OutstandingState.failed(state.outstandingModel,  error.message));
    }
  }
}