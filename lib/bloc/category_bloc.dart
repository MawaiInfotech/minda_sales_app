import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/category_state.dart';
import '../error/api_error.dart';

class CategoryBloc extends Cubit<CategoryState>{
  CategoryBloc(this.productService) : super(CategoryState.initial());

 final ProductService productService;

  Future<void> init()async{
    emit(CategoryState.loading(state.categoryModel));
    try{
      final categoryData = await productService.getCategoryData();
      emit(CategoryState.content(categoryData));
    }on ApiError catch(error){
      emit(CategoryState.failed(state.categoryModel,  error.message));
    }
  }
}