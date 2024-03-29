import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/contact_model.dart';

part 'contact_state.freezed.dart';

@freezed
class ContactState with _$ContactState {
  const factory ContactState.loading(ContactModel contactModel) = _Loading;
  const factory ContactState.content(ContactModel contactModel) = _Content;
  const factory ContactState.success(ContactModel contactModel) = _Success;
  const factory ContactState.failed( ContactModel contactModel, String message) = _Failed;

  factory ContactState.initial() => const ContactState.content(ContactModel());
}