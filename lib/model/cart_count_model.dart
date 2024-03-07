import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_count_model.g.dart';
part 'cart_count_model.freezed.dart';

@freezed
class CartCountModel with _$CartCountModel{
  const factory CartCountModel({
    @Default(false) bool status,
    @Default("") String message,
    @Default(0) int data,
  }) = _CartCountModel;

  factory CartCountModel.fromJson(Map<String, dynamic> json) => _$CartCountModelFromJson(json);
}