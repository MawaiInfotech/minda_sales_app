import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/add_market_model.dart';

part 'add_market_state.freezed.dart';

@freezed
class AddMarketState with _$AddMarketState {
  const factory AddMarketState.loading(AddMarketModel addMarketModel) = _Loading;
  const factory AddMarketState.content(AddMarketModel addMarketModel) = _Content;
  const factory AddMarketState.success(AddMarketModel addMarketModel, String? message) = _Success;
  const factory AddMarketState.failed( AddMarketModel addMarketModel, String message) = _Failed;

  factory AddMarketState.initial() => const AddMarketState.content(AddMarketModel());
}