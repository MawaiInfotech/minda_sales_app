import 'package:freezed_annotation/freezed_annotation.dart';

part 'removewishlist_model.g.dart';
part 'removewishlist_model.freezed.dart';

@freezed
class RemoveWishlistModel with _$RemoveWishlistModel{
  const factory RemoveWishlistModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _RemoveWishlistModel;

  factory RemoveWishlistModel.fromJson(Map<String, dynamic> json) => _$RemoveWishlistModelFromJson(json);
}