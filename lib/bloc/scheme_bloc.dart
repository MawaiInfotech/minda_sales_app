import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/scheme_state.dart';
import '../error/api_error.dart';
import '../prefbox.dart';

class SchemeBloc extends Cubit<SchemeState>{
  SchemeBloc(this.productService,) : super(SchemeState.initial());

  ProductService productService;
  Future<void> init()async{
    emit(SchemeState.loading(state.schemeModel));
    try{
      //   final token = loginService.getCurrentUser?.token;
      final schemeList = await productService.getSchemes();
      emit(SchemeState.content(schemeList));
    }on ApiError catch(error){
      emit(SchemeState.failed(state.schemeModel,  error.message));
    }
  }
}