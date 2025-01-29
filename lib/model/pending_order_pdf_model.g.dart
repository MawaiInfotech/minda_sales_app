// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_order_pdf_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PendingOrderPdfModelImpl _$$PendingOrderPdfModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PendingOrderPdfModelImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      pdf_path: json['pdf_path'] as String? ?? "",
      excel_path: json['excel_path'] as String? ?? "",
    );

Map<String, dynamic> _$$PendingOrderPdfModelImplToJson(
        _$PendingOrderPdfModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'pdf_path': instance.pdf_path,
      'excel_path': instance.excel_path,
    };
