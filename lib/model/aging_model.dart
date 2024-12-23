import 'package:freezed_annotation/freezed_annotation.dart';

part 'aging_model.g.dart';
part 'aging_model.freezed.dart';

@freezed
class AgingModel with _$AgingModel{
  const factory AgingModel({
    @Default(false) bool status,
    @Default("") String message,
    @Default("") String firm,
    @Default("") String range_0_60,
    @Default("") String range_61_90,
    @Default("") String range_91_120,
    @Default("") String range_121_150,
    @Default("") String range_151_180,
    @Default("") String range_181_210,
    @Default("") String range_211_240,
    @Default("") String range_241_300,
    @Default("") String range_301_360,
    @Default("") String range_361_720,
    @Default("") String range_720,
    @Default("") String date,
    @Default("") String total,
  }) = _AgingModel;

  factory AgingModel.fromJson(Map<String, dynamic> json) => _$AgingModelFromJson(json);
}