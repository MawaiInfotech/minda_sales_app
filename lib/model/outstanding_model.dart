import 'package:freezed_annotation/freezed_annotation.dart';

part 'outstanding_model.g.dart';
part 'outstanding_model.freezed.dart';

@freezed
class OutstandingModel with _$OutstandingModel{
  const factory OutstandingModel({
    @Default(false) bool status,
    @Default("") String message,
    @Default(0) int data,
    @Default("") String firm,
    @Default("") String outstanding,
    @Default("") String invoice,
    @Default("") String payment,
    @Default("") String avl_limit,
    @Default("") String remark,
    @Default("") String date,
    @Default("") String status_t,
  }) = _OutstandingModel;

  factory OutstandingModel.fromJson(Map<String, dynamic> json) => _$OutstandingModelFromJson(json);
}