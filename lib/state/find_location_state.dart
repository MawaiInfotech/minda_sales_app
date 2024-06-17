import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/find_location_model.dart';

part 'find_location_state.freezed.dart';

@freezed
class FindLocationState with _$FindLocationState {
  const factory FindLocationState.loading(FindLocationModel findLocationModel) = _Loading;
  const factory FindLocationState.content(FindLocationModel findLocationModel) = _Content;
  const factory FindLocationState.success(FindLocationModel findLocationModel, String? message) = _Success;
  const factory FindLocationState.failed( FindLocationModel findLocationModel, String message) = _Failed;

  factory FindLocationState.initial() => const FindLocationState.content(FindLocationModel());
}