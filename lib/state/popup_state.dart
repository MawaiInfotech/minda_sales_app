import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/dashboard_model.dart';
import 'package:minda_sales/model/popup_model.dart';

part 'popup_state.freezed.dart';

@freezed
class PopUpState with _$PopUpState {
  const factory PopUpState.loading(PopUpModel popUpModel) = _Loading;
  const factory PopUpState.content(PopUpModel popUpModel) = _Content;
  const factory PopUpState.success(PopUpModel popUpModel) = _Success;
  const factory PopUpState.failed(PopUpModel popUpModel, String message) =
  _Failed;

  factory PopUpState.initial() => const PopUpState.content(PopUpModel());
}