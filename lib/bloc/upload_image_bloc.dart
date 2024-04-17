import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/upload_image_state.dart';

import '../error/api_error.dart';
import '../prefbox.dart';


class UploadImageBloc extends Cubit<UploadImageState>{
  UploadImageBloc(this.profileService,): super(UploadImageState.initial());

  ProfileService profileService;

  Future<void> init(file)async{
    try{
      emit(UploadImageState.loading(state.uploadImageModel));

      final message = await profileService.uploadImage(token, userCode, file);
      emit(UploadImageState.success(state.uploadImageModel, message));
    }on ApiError catch(error){
      emit(UploadImageState.failed(state.uploadImageModel,  error.message));
    }
  }
}