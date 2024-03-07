import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_details_model.g.dart';
part 'network_details_model.freezed.dart';

@freezed
class NetworkDetailsModel with _$NetworkDetailsModel{
  const factory NetworkDetailsModel({
    @JsonKey(name: "name") @Default("") String name,
    @JsonKey(name: "firm") @Default("") String firm,
    @JsonKey(name: "mob_no") @Default("") String mobNo,
    @JsonKey(name: "sub_type") @Default("") String subType,
    @JsonKey(name: "address") @Default("") String address,
  }) = _NetworkDetailsModel;

  factory NetworkDetailsModel.fromJson(Map<String, dynamic> json) => _$NetworkDetailsModelFromJson(json);
}