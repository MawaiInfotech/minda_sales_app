import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/wishlist_view_model.dart';

part 'wishlist_view_state.freezed.dart';

@freezed
class WishlistViewState with _$WishlistViewState {
  const factory WishlistViewState.loading(List<WishlistViewModel> wishlistViewState) =_Loading;
  const factory WishlistViewState.content(List<WishlistViewModel> wishlistViewState) =_Content;
  const factory WishlistViewState.success(List<WishlistViewModel> wishlistViewState) =_Success;
  const factory WishlistViewState.failed(List<WishlistViewModel> wishlistViewState, message) = _Failed;

  factory WishlistViewState.initial() => const WishlistViewState.content([]);
}
