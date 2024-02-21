import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/product_list_state.dart';
import '../error/api_error.dart';

class ProductListBloc extends Cubit<ProductListState>{
  ProductListBloc(this.productService, this.loginService) : super(ProductListState.initial());

  final ProductService productService;
  LoginService loginService;

  void init(String category,String subCategory, String segment)async{
    emit(ProductListState.loading(state.productListModel));
    try{
      final token = loginService.getCurrentUser?.token;
      final userId = loginService.getCurrentUser?.userId;
      final productList = await productService.getProductListData(token!, userId!, category, subCategory, segment);
      emit(ProductListState.content(productList));
    }on ApiError catch(error){
      emit(ProductListState.failed(state.productListModel,  error.message));
    }
  }
}