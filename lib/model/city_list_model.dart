import 'package:freezed_annotation/freezed_annotation.dart';

part 'city_list_model.g.dart';
part 'city_list_model.freezed.dart';

@freezed
class CityListModel with _$CityListModel{
  const factory CityListModel({
    @JsonKey(name: "code") @Default("") String code,
    @JsonKey(name: "name") @Default("") String name,
  }) = _CityListModel;

  factory CityListModel.fromJson(Map<String, dynamic> json) => _$CityListModelFromJson(json);
}