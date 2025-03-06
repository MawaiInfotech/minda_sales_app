import 'package:freezed_annotation/freezed_annotation.dart';

part 'ledger_model.g.dart';
part 'ledger_model.freezed.dart';

@freezed
class LedgerModel with _$LedgerModel{
  const factory LedgerModel({

    @JsonKey(name: "emp_code") @Default("") String empCode,
    @JsonKey(name: "emp_name") @Default("") String empName,
    @JsonKey(name: "file") @Default("") String file,
    @JsonKey(name: "user_id") @Default("") String userId,
    @JsonKey(name: "user_name") @Default("") String userName,

  }) = _LedgerModel;

  factory LedgerModel.fromJson(Map<String, dynamic> json) => _$LedgerModelFromJson(json);
}