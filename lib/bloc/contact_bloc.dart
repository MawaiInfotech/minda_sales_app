import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/contact_state.dart';

import '../error/api_error.dart';


class ContactBloc extends Cubit<ContactState>{
  ContactBloc(this.profileService,): super(ContactState.initial());

  ProfileService profileService;

  Future<void> init()async{
    try{
      emit(ContactState.loading(state.contactModel));
      final message = await profileService.getContactData();
      emit(ContactState.content(message!));
    }on ApiError catch(error){
      emit(ContactState.failed(state.contactModel,  error.message));
    }
  }
}