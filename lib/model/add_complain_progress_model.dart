import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_complain_progress_model.g.dart';
part 'add_complain_progress_model.freezed.dart';

@freezed
class AddComplainProgressModel with _$AddComplainProgressModel{
  const factory AddComplainProgressModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _AddComplainProgressModel;

  factory AddComplainProgressModel.fromJson(Map<String, dynamic> json) => _$AddComplainProgressModelFromJson(json);
}