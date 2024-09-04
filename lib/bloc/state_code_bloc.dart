import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/state_code_state.dart';
import '../error/api_error.dart';

class StateCodeBloc extends Cubit<StateCodeState>{
  StateCodeBloc(this.loginService) : super(StateCodeState.initial());

  final LoginService loginService;

  Future<void> init()async{
    emit(StateCodeState.loading(state.stateCodeModel));
    try{
      final stateCode = await loginService.getStateCode();
      emit(StateCodeState.content(stateCode));
    }on ApiError catch(error){
      emit(StateCodeState.failed(state.stateCodeModel,  error.message));
    }
  }
}