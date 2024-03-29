import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/pending_order_pdf_state.dart';

import '../error/api_error.dart';


class PendingOrderPdfBloc extends Cubit<PendingOrderPdfState>{
  PendingOrderPdfBloc(this.orderService,this.loginService): super(PendingOrderPdfState.initial());

  OrderService orderService;
  LoginService loginService;

  Future<void> init(String custCode)async{
    try{
      final token = loginService.getCurrentUser?.token;
      final userId = loginService.getCurrentUser?.userId;
      emit(PendingOrderPdfState.loading(state.pendingOrderPdfModel));
      final message = await orderService.getPendingOrderPdf(token!, userId!, custCode);
      emit(PendingOrderPdfState.content(message!));
    }on ApiError catch(error){
      emit(PendingOrderPdfState.failed(state.pendingOrderPdfModel,  error.message));
    }
  }
}