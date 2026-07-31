import 'package:bloc/bloc.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/state/submit_service_report_state.dart';

import '../error/api_error.dart';

class SubmitServiceReportBloc extends Cubit<SubmitServiceReportState> {
  SubmitServiceReportBloc(this.serviceReportService)
      : super(SubmitServiceReportState.initial());

  late ServiceReportService serviceReportService;

  Future<void> init(
    String token,
    String empId,
    String custCode,
    String custType,
    String mobileNo,
    String address,
    String machineModelName,
    String machineSlNo,
    String natureOfService,
    String issueReport,
    String partsReplaced,
    String additionalRemark,
    String reqSendMachine,
    String entryDate,
    String dateOfService,
    String designation,
    String email,
    String make,
    String typeOfMachine,
    String machineModelNo,
    String others,
    String unWarranty,
    String unAmc,
    String amcNo,
    String typeVisit,
    String complainDes,
    String remarkMsel,
    String remarkCust,
    String actionTakenBy,
    String targetDate,
    String actionPlan,
    String? customerImage,
    String? imageOne,
    String? imageTwo,
      String isChargable,
      String chargeDetails,
  ) async {
    emit(SubmitServiceReportState.loading(state.submitServiceReportModel));
    try {
      final details = await serviceReportService.submitServiceReport(
          token: token,
          empId: empId,
          custCode: custCode,
          custType: custType,
          mobileNo: mobileNo,
          address: address,
          machineModelName: machineModelName,
          machineSlNo: machineSlNo,
          natureOfService: natureOfService,
          issueReport: issueReport,
          partsReplaced: partsReplaced,
          additionalRemark: additionalRemark,
          reqSendMachine: reqSendMachine,
          entryDate: entryDate,
          dateOfService: dateOfService,
          designation: designation,
          email: email,
          make: make,
          typeOfMachine: typeOfMachine,
          machineModelNo: machineModelNo,
          others: others,
          unWarranty: unWarranty,
          unAmc: unAmc,
          amcNo: amcNo,
          typeVisit: typeVisit,
          complainDes: complainDes,
          remarkMsel: remarkMsel,
          remarkCust: remarkCust,
          actionTakenBy: actionTakenBy,
          targetDate: targetDate,
          actionPlan: actionPlan,
          customerImage: customerImage,
          imageOne: imageOne,
          imageTwo: imageTwo,
          isChargable: isChargable,
          chargeDetails: chargeDetails,
      );
      emit(SubmitServiceReportState.success(state.submitServiceReportModel,
          details?.message, details!.id, details.mobile_no));
    } on ApiError catch (error) {
      //  print(error);
      emit(SubmitServiceReportState.failed(
          state.submitServiceReportModel, error.message));
    }
  }
}
