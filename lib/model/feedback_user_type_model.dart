import 'package:freezed_annotation/freezed_annotation.dart';

part 'feedback_user_type_model.g.dart';
part 'feedback_user_type_model.freezed.dart';

@freezed
class FeedbackUserTypeModel with _$FeedbackUserTypeModel{
  const factory FeedbackUserTypeModel({
    @JsonKey(name: "cust_grp_cd") @Default("") String code,
    @JsonKey(name: "cust_grp_desc") @Default("") String name,
  }) = _FeedbackUserTypeModel;

  factory FeedbackUserTypeModel.fromJson(Map<String, dynamic> json) => _$FeedbackUserTypeModelFromJson(json);
}