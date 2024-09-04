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
    @JsonKey(name: "sub_type") @Default("") String subType,
    @JsonKey(name: "visible_mode") @Default("") String visibleMode,
    @JsonKey(name: "image") @Default("") String image,
    @JsonKey(name: "link") @Default("") String link,
    @JsonKey(name: "pdf") @Default("") String pdf,
  }) = _ComplainProgressModel;

  factory ComplainProgressModel.fromJson(Map<String, dynamic> json) => _$ComplainProgressModelFromJson(json);
}