import 'package:freezed_annotation/freezed_annotation.dart';

part 'scheme_list_model.g.dart';
part 'scheme_list_model.freezed.dart';

@freezed
class SchemeListModel with _$SchemeListModel{
  const factory SchemeListModel({
    @JsonKey(name: "remark") @Default("") String remark,
    @JsonKey(name: "schemeid") @Default("") String schemeid,
  }) = _SchemeListModel;

  factory SchemeListModel.fromJson(Map<String, dynamic> json) => _$SchemeListModelFromJson(json);
}