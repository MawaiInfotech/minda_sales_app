import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_market_model.g.dart';
part 'add_market_model.freezed.dart';

@freezed
class AddMarketModel with _$AddMarketModel{
  const factory AddMarketModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _AddMarketModel;

  factory AddMarketModel.fromJson(Map<String, dynamic> json) => _$AddMarketModelFromJson(json);
}