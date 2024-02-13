import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_complain_model.g.dart';
part 'submit_complain_model.freezed.dart';

@freezed
class SubmitComplainModel with _$SubmitComplainModel{
  const factory SubmitComplainModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _SubmitComplainModel;

  factory SubmitComplainModel.fromJson(Map<String, dynamic> json) => _$SubmitComplainModelFromJson(json);
}