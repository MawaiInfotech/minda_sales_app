import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/cart_address_state.dart';
import 'package:minda_sales/state/profile_state.dart';

import '../error/api_error.dart';


class ProfileBloc extends Cubit<ProfileState>{
  ProfileBloc(this.profileService,this.loginService): super(ProfileState.initial());

  ProfileService profileService;
  LoginService loginService;

  Future<void> init()async{
    try{
      final token = loginService.getCurrentUser?.token;
      final userId = loginService.getCurrentUser?.userId;
      emit(ProfileState.loading(state.profileModel));
      final message = await profileService.getProfileData(token!, userId!);
      emit(ProfileState.content(message!));
    }on ApiError catch(error){
      emit(ProfileState.failed(state.profileModel,  error.message));
    }
  }
}