import 'package:freezed_annotation/freezed_annotation.dart';

part 'complain_terms_model.g.dart';
part 'complain_terms_model.freezed.dart';

@freezed
class ComplainTermsModel with _$ComplainTermsModel{
  const factory ComplainTermsModel({
    @Default(false) bool status,
    @Default("") String message,
    @Default("") String data,
  }) = _ComplainTermsModel;

  factory ComplainTermsModel.fromJson(Map<String, dynamic> json) => _$ComplainTermsModelFromJson(json);
}