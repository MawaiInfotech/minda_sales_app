import 'package:freezed_annotation/freezed_annotation.dart';

part 'remark_type_model.g.dart';
part 'remark_type_model.freezed.dart';

@freezed
class RemarkTypeModel with _$RemarkTypeModel{
  const factory RemarkTypeModel({
    @JsonKey(name: "meaning") @Default("") String meaning,
  }) = _RemarkTypeModel;

  factory RemarkTypeModel.fromJson(Map<String, dynamic> json) => _$RemarkTypeModelFromJson(json);
}