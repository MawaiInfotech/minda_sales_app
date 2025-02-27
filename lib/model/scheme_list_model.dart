import 'package:freezed_annotation/freezed_annotation.dart';

part 'scheme_list_model.g.dart';
part 'scheme_list_model.freezed.dart';

@freezed
class SchemeListModel with _$SchemeListModel{
  const factory SchemeListModel({
    @JsonKey(name: "scheme_name") @Default("") String remark,
    @JsonKey(name: "scheme_id") @Default("") String schemeid,
  }) = _SchemeListModel;

  factory SchemeListModel.fromJson(Map<String, dynamic> json) => _$SchemeListModelFromJson(json);
}