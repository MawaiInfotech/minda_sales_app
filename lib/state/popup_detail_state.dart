import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/dashboard_model.dart';
import 'package:minda_sales/model/popup_detail_model.dart';
import 'package:minda_sales/model/popup_model.dart';

part 'popup_detail_state.freezed.dart';

@freezed
class PopUpDetailState with _$PopUpDetailState {
  const factory PopUpDetailState.loading(PopUpDetailModel popUpDetailModel) = _Loading;
  const factory PopUpDetailState.content(PopUpDetailModel popUpDetailModel) = _Content;
  const factory PopUpDetailState.success(PopUpDetailModel popUpDetailModel) = _Success;
  const factory PopUpDetailState.failed(PopUpDetailModel popUpDetailModel, String message) =
  _Failed;

  factory PopUpDetailState.initial() => const PopUpDetailState.content(PopUpDetailModel());
}