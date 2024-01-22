import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_confirm_model.g.dart';
part 'order_confirm_model.freezed.dart';

@freezed
class OrderConfirmModel with _$OrderConfirmModel{
  const factory OrderConfirmModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _OrderConfirmModel;

  factory OrderConfirmModel.fromJson(Map<String, dynamic> json) => _$OrderConfirmModelFromJson(json);
}