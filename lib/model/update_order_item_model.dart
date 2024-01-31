import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_order_item_model.g.dart';
part 'update_order_item_model.freezed.dart';

@freezed
class UpdateOrderItemModel with _$UpdateOrderItemModel{
  const factory UpdateOrderItemModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _UpdateOrderItemModel;

  factory UpdateOrderItemModel.fromJson(Map<String, dynamic> json) => _$UpdateOrderItemModelFromJson(json);
}