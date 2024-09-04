import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/homepage_service.dart';
import '../error/api_error.dart';
import '../state/catalogue_state.dart';

class CatalogueBloc extends Cubit<CatalogueState>{
  CatalogueBloc(this.homePageService) : super(CatalogueState.initial());

  final HomePageService homePageService;

  Future<void> init()async {
    emit(CatalogueState.loading(state.catalogueModel));
    try {
      final categoryData = await homePageService.getCatalogueData();
      emit(CatalogueState.content(categoryData));
    } on ApiError catch (error) {
      emit(CatalogueState.failed(state.catalogueModel, error.message));
    }
  }
}