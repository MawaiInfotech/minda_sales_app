import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/state_code_state.dart';
import '../error/api_error.dart';

class NetworkStateBloc extends Cubit<StateCodeState>{
  NetworkStateBloc(this.homePageService) : super(StateCodeState.initial());

  final HomePageService homePageService;

  Future<void> init()async{
    emit(StateCodeState.loading(state.stateCodeModel));
    try{
      final stateCode = await homePageService.getStateCode();
      emit(StateCodeState.content(stateCode));
    }on ApiError catch(error){
      emit(StateCodeState.failed(state.stateCodeModel,  error.message));
    }
  }
}