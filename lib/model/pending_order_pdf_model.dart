import 'package:freezed_annotation/freezed_annotation.dart';

part 'pending_order_pdf_model.g.dart';
part 'pending_order_pdf_model.freezed.dart';

@freezed
class PendingOrderPdfModel with _$PendingOrderPdfModel{
  const factory PendingOrderPdfModel({
    @Default(false) bool status,
    @Default("") String message,
    @Default("") String pdf_path,
    @Default("") String excel_path,
  }) = _PendingOrderPdfModel;

  factory PendingOrderPdfModel.fromJson(Map<String, dynamic> json) => _$PendingOrderPdfModelFromJson(json);
}