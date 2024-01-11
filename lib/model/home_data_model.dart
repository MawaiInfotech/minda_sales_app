import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_data_model.g.dart';
part 'home_data_model.freezed.dart';

@freezed
class HomeDataModel with _$HomeDataModel{
  const factory HomeDataModel({
    @JsonKey(name: "file_id") @Default("") String file_id,
    @JsonKey(name: "file_sname") @Default("") String fileName,
  }) = _HomeDataModel;

  factory HomeDataModel.fromJson(Map<String, dynamic> json) => _$HomeDataModelFromJson(json);
}