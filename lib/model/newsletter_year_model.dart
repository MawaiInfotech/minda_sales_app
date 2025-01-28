import 'package:freezed_annotation/freezed_annotation.dart';


part 'newsletter_year_model.freezed.dart';
part 'newsletter_year_model.g.dart';

@freezed
class NewsletterYearModel with _$NewsletterYearModel{
  const factory NewsletterYearModel({
    @Default(<int> []) List<int> data,

    //   @Default(<String> []) List whatsNew,
  }) = _NewsletterYearModel;

  factory NewsletterYearModel.fromJson(Map<String, dynamic> json) => _$NewsletterYearModelFromJson(json);
}