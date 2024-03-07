import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/pending_qty_model.dart';

part 'pending_qty_state.freezed.dart';

@freezed
class PendingQtyState with _$PendingQtyState {
  const factory PendingQtyState.loading(List<PendingQtyModel> pendingQtyModel) =_Loading;
  const factory PendingQtyState.content(List<PendingQtyModel> pendingQtyModel) =_Content;
  const factory PendingQtyState.success(List<PendingQtyModel> pendingQtyModel) =_Success;
  const factory PendingQtyState.failed(List <PendingQtyModel> pendingQtyModel, message) = _Failed;

  factory PendingQtyState.initial() => const PendingQtyState.content([]);
}