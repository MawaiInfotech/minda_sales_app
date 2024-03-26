import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/popup_media_model.dart';


part 'popup_media_state.freezed.dart';

@freezed
class PopupMediaState with _$PopupMediaState {
  const factory PopupMediaState.loading(List<PopupMediaModel> popupMediaModel) =_Loading;
  const factory PopupMediaState.content(List<PopupMediaModel> popupMediaModel) =_Content;
  const factory PopupMediaState.success(List<PopupMediaModel> popupMediaModel) =_Success;
  const factory PopupMediaState.failed(List< PopupMediaModel> popupMediaModel, message) = _Failed;

  factory PopupMediaState.initial() => const PopupMediaState.content([]);
}
