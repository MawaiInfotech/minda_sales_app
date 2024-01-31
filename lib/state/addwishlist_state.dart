import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/add_to_cart_model.dart';
import 'package:minda_sales/model/addwishlist_model.dart';

part 'addwishlist_state.freezed.dart';

@freezed
class AddWislistState with _$AddWislistState {
  const factory AddWislistState.loading(AddWislistModel addWislistModel) = _Loading;
  const factory AddWislistState.content(AddWislistModel addWislistModel) = _Content;
  const factory AddWislistState.success(AddWislistModel addWislistModel, String? message) = _Success;
  const factory AddWislistState.failed(AddWislistModel addWislistModel, String message) = _Failed;

  factory AddWislistState.initial() => const AddWislistState.content(AddWislistModel());
}