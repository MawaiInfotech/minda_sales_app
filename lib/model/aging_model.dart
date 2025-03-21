import 'package:freezed_annotation/freezed_annotation.dart';

part 'aging_model.g.dart';
part 'aging_model.freezed.dart';

@freezed
class AgingModel with _$AgingModel{
  const factory AgingModel({
    @Default("") String firm,
    @Default("") String range_0_30,
    @Default("") String range_31_60,
    @Default("") String range_61_90,
    @Default("") String range_91_120,
    @Default("") String date,
    @Default("") String total,
  }) = _AgingModel;

  factory AgingModel.fromJson(Map<String, dynamic> json) => _$AgingModelFromJson(json);
}