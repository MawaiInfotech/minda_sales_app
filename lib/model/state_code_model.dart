import 'package:freezed_annotation/freezed_annotation.dart';

part 'state_code_model.g.dart';
part 'state_code_model.freezed.dart';

@freezed
class StateCodeModel with _$StateCodeModel{
  const factory StateCodeModel({
    @JsonKey(name: "code") @Default("") String code,
    @JsonKey(name: "name") @Default("") String name,
  }) = _StateCodeModel;

  factory StateCodeModel.fromJson(Map<String, dynamic> json) => _$StateCodeModelFromJson(json);
}