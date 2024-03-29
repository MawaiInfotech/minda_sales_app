import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/complain_terms_model.dart';

part 'complain_terms_state.freezed.dart';

@freezed
class ComplainTermsState with _$ComplainTermsState {
  const factory ComplainTermsState.loading(ComplainTermsModel complainTermsModel) = _Loading;
  const factory ComplainTermsState.content(ComplainTermsModel complainTermsModel) = _Content;
  const factory ComplainTermsState.success(ComplainTermsModel complainTermsModel) = _Success;
  const factory ComplainTermsState.failed( ComplainTermsModel complainTermsModel, String message) = _Failed;

  factory ComplainTermsState.initial() => const ComplainTermsState.content(ComplainTermsModel());
}