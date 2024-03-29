import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/pending_order_pdf_model.dart';

part 'pending_order_pdf_state.freezed.dart';

@freezed
class PendingOrderPdfState with _$PendingOrderPdfState {
  const factory PendingOrderPdfState.loading(PendingOrderPdfModel pendingOrderPdfModel) = _Loading;
  const factory PendingOrderPdfState.content(PendingOrderPdfModel pendingOrderPdfModel) = _Content;
  const factory PendingOrderPdfState.success(PendingOrderPdfModel pendingOrderPdfModel) = _Success;
  const factory PendingOrderPdfState.failed( PendingOrderPdfModel pendingOrderPdfModel, String message) = _Failed;

  factory PendingOrderPdfState.initial() => const PendingOrderPdfState.content(PendingOrderPdfModel());
}