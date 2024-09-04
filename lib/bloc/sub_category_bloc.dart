import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/sub_category_state.dart';
import '../error/api_error.dart';

class SubCategoryBloc extends Cubit<SubCategoryState>{
  SubCategoryBloc(this.productService) : super(SubCategoryState.initial());

  final ProductService productService;

  Future<void> init(String token,String userId, String catCode)async{
    emit(SubCategoryState.loading(state.subCategoryModel));
    try{
      final subCategoryData = await productService.getSubCategoryData(token,userId,catCode);
      emit(SubCategoryState.content(subCategoryData));
    }on ApiError catch(error){
      emit(SubCategoryState.failed(state.subCategoryModel,  error.message));
    }
  }


}