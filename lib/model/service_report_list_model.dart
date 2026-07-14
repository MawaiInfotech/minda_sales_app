import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_report_list_model.g.dart';
part 'service_report_list_model.freezed.dart';

@freezed
class ServiceReportListModel with _$ServiceReportListModel{
  const factory ServiceReportListModel({
    @JsonKey(name: "id") @Default("") String id,
    @JsonKey(name: "emp_id") @Default("") String empId,
    @JsonKey(name: "cust_code") @Default("") String custCode,
    @JsonKey(name: "cust_type") @Default("") String custType,
    @JsonKey(name: "cust_name") @Default("") String custName,
    @JsonKey(name: "mobile_no") @Default("") String mobileNo,
    @JsonKey(name: "address") @Default("") String address,
    @JsonKey(name: "mchin_model_name") @Default("") String machineModelName,
    @JsonKey(name: "machine_slno") @Default("") String machine_slno,
    @JsonKey(name: "nature_of_service") @Default("") String nature_of_service,
    @JsonKey(name: "happy_code_very") @Default("") String happyCodeVery,
    @JsonKey(name: "status") @Default("") String status,
    @JsonKey(name: "ser_token_no") @Default("") String serTokenNo,
    @JsonKey(name: "entry_dt") @Default("") String entryDt,
    @JsonKey(name: "dt_of_serv") @Default("") String dtOfServ,
    @JsonKey(name: "designation") @Default("") String designation,
    @JsonKey(name: "email") @Default("") String email,
    @JsonKey(name: "make") @Default("") String make,
    @JsonKey(name: "type_of_mchin") @Default("") String type_of_mchin,
    @JsonKey(name: "mchin_modelno") @Default("") String mchin_modelno,
    @JsonKey(name: "others") @Default("") String others,
    @JsonKey(name: "un_warnty") @Default("") String un_warnty,
    @JsonKey(name: "un_amc") @Default("") String un_amc,
    @JsonKey(name: "amc_no") @Default("") String amc_no,
    @JsonKey(name: "type_visit") @Default("") String type_visit,
    @JsonKey(name: "complain_des") @Default("") String complain_des,
    @JsonKey(name: "remark_msel") @Default("") String remark_msel,
    @JsonKey(name: "remark_cust") @Default("") String remark_cust,
    @JsonKey(name: "action_takenby") @Default("") String action_takenby,
    @JsonKey(name: "target_dt") @Default("") String target_dt,
    @JsonKey(name: "action_plan") @Default("") String action_plan,
    @JsonKey(name: "pdflink") @Default("") String pdflink,
    @JsonKey(name: "imageone") @Default("") String imageone,
    @JsonKey(name: "imagetwo") @Default("") String imagetwo,
  }) = _ServiceReportListModel;

  factory ServiceReportListModel.fromJson(Map<String, dynamic> json) => _$ServiceReportListModelFromJson(json);
}