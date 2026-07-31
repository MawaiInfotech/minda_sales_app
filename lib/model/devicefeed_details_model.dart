import 'package:freezed_annotation/freezed_annotation.dart';

part 'devicefeed_details_model.freezed.dart';
part 'devicefeed_details_model.g.dart';

@freezed
class DeviceFeedDetailsModel with _$DeviceFeedDetailsModel {
  const factory DeviceFeedDetailsModel({
    @JsonKey(name: "keycount") @Default("") String keyCount,
    @JsonKey(name: "energy") @Default("") String energy,
    @JsonKey(name: "runtime") @Default("") String runtime,
    @JsonKey(name: "ver") @Default("") String version,
    @JsonKey(name: "status") @Default("") String status,

  }) = _DeviceFeedDetailsModel;


  factory DeviceFeedDetailsModel.fromJson(Map<String, dynamic> json) => _$DeviceFeedDetailsModelFromJson(json);
}