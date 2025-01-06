import 'package:freezed_annotation/freezed_annotation.dart';

part 'scheme_model.g.dart';
part 'scheme_model.freezed.dart';

@freezed
class SchemeModel with _$SchemeModel{
  const factory SchemeModel({
    @JsonKey(name: "schemeid") @Default("") String schemeId,
    @JsonKey(name: "scheme_name") @Default("") String schemeName,
    @JsonKey(name: "prod_id") @Default("") String prodId,
    @JsonKey(name: "remark") @Default("") String remark,
    @JsonKey(name: "frm_dt") @Default("") String fromDate,
    @JsonKey(name: "to_dt") @Default("") String toDate,
  }) = _SchemeModel;

  factory SchemeModel.fromJson(Map<String, dynamic> json) => _$SchemeModelFromJson(json);
}