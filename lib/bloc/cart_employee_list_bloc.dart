import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import '../error/api_error.dart';
import '../state/cart_employee_list_state.dart';

class CartEmployeeListBloc extends Cubit<CartEmployeeListState>{
  CartEmployeeListBloc(this.productService) : super(CartEmployeeListState.initial());

  final ProductService productService;

  Future<void> init(String token, String empCode)async{
    emit(CartEmployeeListState.loading(state.cartEmployeeListModel));
    try{
      final cartEmployeeList = await productService.getCartEmployeeListData(token, empCode);
      emit(CartEmployeeListState.content(cartEmployeeList));
    }on ApiError catch(error){
      emit(CartEmployeeListState.failed(state.cartEmployeeListModel,  error.message));
    }
  }

  Future<void> reportList(String token, String empCode)async{
    emit(CartEmployeeListState.loading(state.cartEmployeeListModel));
    try{
      final cartEmployeeList = await productService.getReportEmployeeListData(token, empCode);
      emit(CartEmployeeListState.content(cartEmployeeList));
    }on ApiError catch(error){
      emit(CartEmployeeListState.failed(state.cartEmployeeListModel,  error.message));
    }
  }
}