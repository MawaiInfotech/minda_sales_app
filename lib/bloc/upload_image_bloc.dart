import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/upload_image_state.dart';

import '../error/api_error.dart';


class UploadImageBloc extends Cubit<UploadImageState>{
  UploadImageBloc(this.profileService,this.loginService): super(UploadImageState.initial());

  ProfileService profileService;
  LoginService loginService;

  Future<void> init(file)async{
    try{
      final token = loginService.getCurrentUser?.token;
      final userId = loginService.getCurrentUser?.userId;
      emit(UploadImageState.loading(state.uploadImageModel));

      final message = await profileService.uploadImage(token!, userId!, file);
      emit(UploadImageState.success(state.uploadImageModel, message));
    }on ApiError catch(error){
      emit(UploadImageState.failed(state.uploadImageModel,  error.message));
    }
  }
}