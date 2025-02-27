import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minda_sales/model/ledger_model.dart';
import 'package:minda_sales/model/ledger_model.dart';
import 'package:minda_sales/model/ledger_model.dart';
import 'package:minda_sales/model/ledger_model.dart';
import 'package:minda_sales/model/newletter_model.dart';

part 'ledger_state.freezed.dart';

@freezed
class LedgerState with _$LedgerState {
  const factory LedgerState.loading(List<LedgerModel> ledgerModel) =_Loading;
  const factory LedgerState.content(List<LedgerModel> ledgerModel) =_Content;
  const factory LedgerState.success(List<LedgerModel> ledgerModel) =_Success;
  const factory LedgerState.failed(List< LedgerModel> ledgerModel, message) = _Failed;

  factory LedgerState.initial() => const LedgerState.content([]);
}
