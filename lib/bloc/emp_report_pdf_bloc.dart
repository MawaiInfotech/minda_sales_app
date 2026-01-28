import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/pending_order_pdf_state.dart';

import '../error/api_error.dart';
import '../prefbox.dart';


class EmpReportPdfBloc extends Cubit<PendingOrderPdfState>{
  EmpReportPdfBloc(this.orderService,): super(PendingOrderPdfState.initial());

  OrderService orderService;
  Future<void> init(String custCode,String fDate,String tDate)async{
    try{

      emit(PendingOrderPdfState.loading(state.pendingOrderPdfModel));
      final message = await orderService.getReportExcel(token, custCode,fDate,tDate);
      emit(PendingOrderPdfState.content(message!));
    }on ApiError catch(error){
      emit(PendingOrderPdfState.failed(state.pendingOrderPdfModel,  error.message));
    }
  }
}