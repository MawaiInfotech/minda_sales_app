import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/removewishlist_model.dart';

part 'removewishlist_state.freezed.dart';

@freezed
class RemoveWishlistState with _$RemoveWishlistState {
  const factory RemoveWishlistState.loading(RemoveWishlistModel removeWishlistModel) = _Loading;
  const factory RemoveWishlistState.content(RemoveWishlistModel removeWishlistModel) = _Content;
  const factory RemoveWishlistState.success(RemoveWishlistModel removeWishlistModel, String? message) = _Success;
  const factory RemoveWishlistState.failed(RemoveWishlistModel removeWishlistModel, String message) = _Failed;

  factory RemoveWishlistState.initial() => const RemoveWishlistState.content(RemoveWishlistModel());
}