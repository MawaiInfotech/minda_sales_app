import 'package:freezed_annotation/freezed_annotation.dart';

part 'complain_subtype_model.g.dart';
part 'complain_subtype_model.freezed.dart';

@freezed
class ComplainSubtypeModel with _$ComplainSubtypeModel{
  const factory ComplainSubtypeModel({
    @JsonKey(name: "control_code") @Default("") String controlCode,
    @JsonKey(name: "meaning") @Default("") String meaning,
  }) = _ComplainSubtypeModel;

  factory ComplainSubtypeModel.fromJson(Map<String, dynamic> json) => _$ComplainSubtypeModelFromJson(json);
}