import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/logout_model.dart';

part 'logout_state.freezed.dart';

@freezed
class LogoutState with _$LogoutState {
  const factory LogoutState.loading(LogoutModel logoutModel) = _Loading;
  const factory LogoutState.content(LogoutModel logoutModel) = _Content;
  const factory LogoutState.success(LogoutModel logoutModel, String? message) = _Success;
  const factory LogoutState.failed(LogoutModel logoutModel, String message) = _Failed;

  factory LogoutState.initial() => const LogoutState.content(LogoutModel());
}