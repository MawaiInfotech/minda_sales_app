import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/add_market_model.dart';
import 'package:minda_sales/model/decrease_badge_count_model.dart';

part 'decrease_badge_count_state.freezed.dart';

@freezed
class DecreaseBadgeCountState with _$DecreaseBadgeCountState {
  const factory DecreaseBadgeCountState.loading(DecreaseBadgeCountModel decreaseBadgeCountModel) = _Loading;
  const factory DecreaseBadgeCountState.content(DecreaseBadgeCountModel decreaseBadgeCountModel) = _Content;
  const factory DecreaseBadgeCountState.success(DecreaseBadgeCountModel decreaseBadgeCountModel, String? message) = _Success;
  const factory DecreaseBadgeCountState.failed( DecreaseBadgeCountModel decreaseBadgeCountModel, String message) = _Failed;

  factory DecreaseBadgeCountState.initial() => const DecreaseBadgeCountState.content(DecreaseBadgeCountModel());
}