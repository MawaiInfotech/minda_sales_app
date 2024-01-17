import 'package:freezed_annotation/freezed_annotation.dart';

part 'remove_cart_item_model.g.dart';
part 'remove_cart_item_model.freezed.dart';

@freezed
class RemoveCartItemModel with _$RemoveCartItemModel{
  const factory RemoveCartItemModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _RemoveCartItemModel;

  factory RemoveCartItemModel.fromJson(Map<String, dynamic> json) => _$RemoveCartItemModelFromJson(json);
}