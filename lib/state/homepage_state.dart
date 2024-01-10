import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/dashboard_model.dart';

part 'homepage_state.freezed.dart';

@freezed
class HomepageState with _$HomepageState {
  const factory HomepageState.loading(DashboardModel dashboardModel) = _Loading;
  const factory HomepageState.content(DashboardModel dashboardModel) = _Content;
  const factory HomepageState.success(DashboardModel dashboardModel) = _Success;
  const factory HomepageState.failed(DashboardModel dashboardModel, String message) =
  _Failed;

  factory HomepageState.initial() => const HomepageState.content(DashboardModel());
}