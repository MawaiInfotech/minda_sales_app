import 'package:freezed_annotation/freezed_annotation.dart';

part 'complain_progress_model.g.dart';
part 'complain_progress_model.freezed.dart';

@freezed
class ComplainProgressModel with _$ComplainProgressModel{
  const factory ComplainProgressModel({
    @JsonKey(name: "id") @Default(0) int id,
    @JsonKey(name: "token_id") @Default("") String tokenId,
    @JsonKey(name: "remark") @Default("") String remark,
    @JsonKey(name: "status") @Default("") String status,
    @JsonKey(name: "date") @Default("") String date,
    @JsonKey(name: "time") @Default("") String time,
    @JsonKey(name: "image1_path") @Default("") String image1Path,
    @JsonKey(name: "image2_path") @Default("") String image2Path,
    @JsonKey(name: "image3_path") @Default("") String image3Path,
    @JsonKey(name: "image4_path") @Default("") String image4Path,

  }) = _ComplainProgressModel;

  factory ComplainProgressModel.fromJson(Map<String, dynamic> json) => _$ComplainProgressModelFromJson(json);
}