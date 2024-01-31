import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/update_order_item_state.dart';

import '../error/api_error.dart';


class UpdateOrderItemBloc extends Cubit<UpdateOrderItemState>{
  UpdateOrderItemBloc(this.orderService): super(UpdateOrderItemState.initial());

  OrderService orderService;

  Future<void> init(String token, String lineId, String type, String quantity)async{
    try{
      emit(UpdateOrderItemState.loading(state.updateOrderItemModel));
      final message = await orderService.updateProductDetails(token, lineId, type, quantity);
      emit(UpdateOrderItemState.success(state.updateOrderItemModel, message));
    }on ApiError catch(error){
      emit(UpdateOrderItemState.failed(state.updateOrderItemModel,  error.message));
    }
  }
}