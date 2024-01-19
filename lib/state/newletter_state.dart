import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/newletter_model.dart';

part 'newletter_state.freezed.dart';

@freezed
class NewletterState with _$NewletterState {
  const factory NewletterState.loading(List<NewletterModel> newletterModel) =_Loading;
  const factory NewletterState.content(List<NewletterModel> newletterModel) =_Content;
  const factory NewletterState.success(List<NewletterModel> newletterModel) =_Success;
  const factory NewletterState.failed(List<NewletterModel> newletterModel, message) = _Failed;

  factory NewletterState.initial() => const NewletterState.content([]);
}
