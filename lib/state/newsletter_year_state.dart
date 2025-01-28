import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/newsletter_year_model.dart';


part 'newsletter_year_state.freezed.dart';

@freezed
class NewsletterYearState with _$NewsletterYearState {
  const factory NewsletterYearState.loading(NewsletterYearModel newsletterYearModel) = _Loading;
  const factory NewsletterYearState.content(NewsletterYearModel newsletterYearModel) = _Content;
  const factory NewsletterYearState.success(NewsletterYearModel newsletterYearModel) = _Success;
  const factory NewsletterYearState.failed( NewsletterYearModel newsletterYearModel, String error) =_Failed;

  factory NewsletterYearState.initial() => const NewsletterYearState.content(NewsletterYearModel());
}