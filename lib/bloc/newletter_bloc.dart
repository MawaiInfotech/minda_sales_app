import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/newletter_state.dart';
import '../error/api_error.dart';

class NewletterBloc extends Cubit<NewletterState>{
  NewletterBloc(this.homePageService) : super(NewletterState.initial());

  final HomePageService homePageService;

  Future<void> init(String token, String fromDate, String toDate)async{
    emit(NewletterState.loading(state.newletterModel));
    try{
      final newletterList = await homePageService.getNewletterData(token,fromDate,toDate);
      emit(NewletterState.content(newletterList));
    }on ApiError catch(error){
      emit(NewletterState.failed(state.newletterModel,  error.message));
    }
  }
}