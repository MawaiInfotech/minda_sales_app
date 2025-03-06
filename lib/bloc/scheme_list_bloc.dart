import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/scheme_list_state.dart';
import '../error/api_error.dart';

class SchemeListBloc extends Cubit<SchemeListState>{
  SchemeListBloc(this.productService) : super(SchemeListState.initial());

  final ProductService productService;

  Future<void> init(String token, String schemeId, String partNo)async{
    emit(SchemeListState.loading(state.schemeListModel));
    try{
      final schemeList = await productService.getSchemeList(token, schemeId,partNo);
      emit(SchemeListState.content(schemeList));
    }on ApiError catch(error){
      emit(SchemeListState.failed(state.schemeListModel,  error.message));
    }
  }
}