import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/customer_category_state.dart';
import '../error/api_error.dart';

class CustomerCategoryBloc extends Cubit<CustomerCategoryState>{
  CustomerCategoryBloc(this.profileService) : super(CustomerCategoryState.initial());

  final ProfileService profileService;

  Future<void> init()async{
    emit(CustomerCategoryState.loading(state.customerCategoryModel));
    try{
      final custList = await profileService.getCustomerCategory();
      emit(CustomerCategoryState.content(custList));
    }on ApiError catch(error){
      emit(CustomerCategoryState.failed(state.customerCategoryModel,  error.message));
    }
  }
}