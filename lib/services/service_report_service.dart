
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:io' as Io;
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:minda_sales/model/profile_model.dart';
import 'package:minda_sales/model/service_report_list_model.dart';
import 'package:minda_sales/model/submit_service_report_model.dart';
import '../error/api_error.dart';
import '../model/complain_subtype_model.dart';
import '../prefbox.dart';
import 'constant.dart';

class ServiceReportService{


  /// Customer Type List Data
  Future<List<ComplainSubtypeModel>> getVisitTypeData(String type) async {
    var url = '${root}product/sendcodelist';
    final body = {
      "token" : token,
      "type" : type
  };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => ComplainSubtypeModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  Future<SubmitServiceReportModel?> submitServiceReport({
    required String token,
    required String empId,
    required String custCode,
    required String custType,
    required String mobileNo,
    required String address,
    required String machineModelName,
    required String machineSlNo,
    required String natureOfService,
    required String issueReport,
    required String partsReplaced,
    required String additionalRemark,
    required String reqSendMachine,
    required String entryDate,
    required String dateOfService,
    required String designation,
    required String email,
    required String make,
    required String typeOfMachine,
    required String machineModelNo,
    required String others,
    required String unWarranty,
    required String unAmc,
    required String amcNo,
    required String typeVisit,
    required String complainDes,
    required String remarkMsel,
    required String remarkCust,
    required String actionTakenBy,
    required String targetDate,
    required String actionPlan,
    String? customerImage,
    String? imageOne,
    String? imageTwo,
    required String isChargable,
    required String chargeDetails,

  }) async {
    const url = "${root}product/serviceform";

    String convertToBase64(String? path) {
      if (path == null || path.isEmpty) return "";

      final bytes = Io.File(path).readAsBytesSync();
      final img64 = base64Encode(bytes);

      String extension(String base64) {
        switch (base64.characters.first) {
          case '/':
            return "jpeg";
          case 'i':
            return "png";
          case 'R':
            return "gif";
          case 'U':
            return "webp";
          default:
            return "jpeg";
        }
      }

      return "data:image/${extension(img64)};base64,$img64";
    }

    final body = {
      "token": token,
      "emp_id": empId,
      "cust_code": custCode,
      "cust_type": custType,
      "mobile_no": mobileNo,
      "address": address,
      "mchin_model_name": machineModelName,
      "machine_slno": machineSlNo,
      "nature_of_service": natureOfService,
      "issue_report": issueReport,
      "parts_replaced": partsReplaced,
      "additional_remark": additionalRemark,
      "req_send_machin": reqSendMachine,
      "entry_dt": entryDate,
      "dt_of_serv": dateOfService,
      "designation": designation,
      "email": email,
      "make": make,
      "type_of_mchin": typeOfMachine,
      "mchin_modelno": machineModelNo,
      "others": others,
      "un_warnty": unWarranty,
      "un_amc": unAmc,
      "amc_no": amcNo,
      "type_visit": typeVisit,
      "complain_des": complainDes,
      "remark_msel": remarkMsel,
      "remark_cust": remarkCust,
      "action_takenby": actionTakenBy,
      "target_dt": targetDate,
      "action_plan": actionPlan,
      "slnoimage": convertToBase64(customerImage),
      "image_one": convertToBase64(imageOne),
      "image_two": convertToBase64(imageTwo),
      "otp_type": "Y",
      "charge_status": isChargable,
      "charge_val": chargeDetails,
    };

    // print(body);

    final response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: jsonEncode(body),
    );

    try {
      final responseBody = jsonDecode(response.body);

      if (responseBody["status"] == true) {
        return SubmitServiceReportModel.fromJson(responseBody);
      } else {
        throw ApiError.fromResponse(responseBody["message"]);
      }
    } catch (e) {
      _handleError(e);
    }

    return null;
  }

  Future<String?> happyCodeVerify(String id,String otp)async{
    const url = "${root}product/verify-happy-code";
    final body = {
      "token" : token,
      "id" : id,
      "happy_code" : otp
    };

    final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);

      if(responseBody["status"] == true){

        return responseBody["message"];
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      _handleError(e);
    }
    return null;
  }

  Future<List<ServiceReportListModel>> getServiceReportList(
      String fromDate, String toDate, String empCode
      ) async {
    const url = '${root}product/serviceFormList';
    final body = {
      "token" : token,
      "type" : userType,
      "user_id" : userCode,
      "from_dt": fromDate,
      "to_dt": toDate,
      "emp_code": empCode
    };

    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => ServiceReportListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  Future<ServiceReportListModel?> getServiceReportDetail(String id) async {
    const url = '${root}product/viewservicedata';
    final body = {
      "token" : token,
      "id" : id
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        return ServiceReportListModel.fromJson(responseBody["data"]);
      }
    } catch (e) {
      _handleError(e);
    }
    return null;
  }

  Future<String?> sendHappyCode(String id)async{
    const url = "${root}product/sendHappyCode";
    final body = {
      "token" : token,
      "id" : id,
    };

    final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      // print(responseBody);
      if(responseBody["status"] == true){

        return responseBody["message"];
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      _handleError(e);
    }
    return null;
  }

  Future<ProfileModel?> getUserData( String custId)async{
    const url = "${root}product/custdetailsservice";
    final body = {
      "token" : token,
      "cust_code" : custId
    };
    print(body);
    final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      print(responseBody);
      if(responseBody["status"] == true){
        return ProfileModel.fromJson(responseBody["data"]);
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      _handleError(e);
    }
    return const ProfileModel();
  }

  void _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }
}