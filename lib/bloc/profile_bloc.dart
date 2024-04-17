import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/cart_address_state.dart';
import 'package:minda_sales/state/profile_state.dart';

import '../error/api_error.dart';
import '../prefbox.dart';


class ProfileBloc extends Cubit<ProfileState>{
  ProfileBloc(this.profileService,): super(ProfileState.initial());

  ProfileService profileService;

  Future<void> init()async{
    try{

      emit(ProfileState.loading(state.profileModel));
      final message = await profileService.getProfileData(token, userCode);
      emit(ProfileState.content(message!));
    }on ApiError catch(error){
      emit(ProfileState.failed(state.profileModel,  error.message));
    }
  }
}