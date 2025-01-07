import 'package:freezed_annotation/freezed_annotation.dart';

part 'decrease_badge_count_model.g.dart';
part 'decrease_badge_count_model.freezed.dart';

@freezed
class DecreaseBadgeCountModel with _$DecreaseBadgeCountModel{
  const factory DecreaseBadgeCountModel({
    @Default(false) bool status,
    @Default("") String message,
  }) = _DecreaseBadgeCountModel;

  factory DecreaseBadgeCountModel.fromJson(Map<String, dynamic> json) => _$DecreaseBadgeCountModelFromJson(json);
}