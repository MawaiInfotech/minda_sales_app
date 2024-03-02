import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_address_model.g.dart';
part 'cart_address_model.freezed.dart';

@freezed
class CartAddressModel with _$CartAddressModel{
  const factory CartAddressModel({
    @Default("") String name,
    @Default("") String address,
    @Default("") String city,
    @Default("") String state,
    @Default("") String pincode,
    @Default("") String country,
  }) = _CartAddressModel;

  factory CartAddressModel.fromJson(Map<String, dynamic> json) => _$CartAddressModelFromJson(json);
}