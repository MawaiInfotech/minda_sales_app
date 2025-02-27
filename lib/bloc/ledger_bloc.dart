import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/ledger_state.dart';
import 'package:minda_sales/state/newletter_state.dart';
import '../error/api_error.dart';

class LedgerBloc extends Cubit<LedgerState>{
  LedgerBloc(this.homePageService) : super(LedgerState.initial());

  final HomePageService homePageService;

  Future<void> init()async{
    emit(LedgerState.loading(state.ledgerModel));
    try{
      final ledgerList = await homePageService.getLedgerData(token, userCode);
      emit(LedgerState.content(ledgerList));
    }on ApiError catch(error){
      emit(LedgerState.failed(state.ledgerModel,  error.message));
    }
  }
}