import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/pending_order_pdf_state.dart';

import '../error/api_error.dart';
import '../prefbox.dart';


class AggingPdfBloc extends Cubit<PendingOrderPdfState>{
  AggingPdfBloc(this.orderService,): super(PendingOrderPdfState.initial());

  OrderService orderService;
  Future<void> init(String custCode)async{
    try{
      // final token = loginService.getCurrentUser?.token;
      // final userId = loginService.getCurrentUser?.userId;
      emit(PendingOrderPdfState.loading(state.pendingOrderPdfModel));
      final message = await orderService.getAgingPdf(token, userCode, custCode);
      emit(PendingOrderPdfState.content(message!));
    }on ApiError catch(error){
      emit(PendingOrderPdfState.failed(state.pendingOrderPdfModel,  error.message));
    }
  }
}