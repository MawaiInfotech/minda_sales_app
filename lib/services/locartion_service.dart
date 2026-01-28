import 'dart:async';
import 'dart:convert';
import 'dart:io' as Io;
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:minda_sales/model/checkinout_model.dart';
import 'package:minda_sales/model/daily_activity_model.dart';
import 'package:minda_sales/model/location_details_model.dart';
import 'package:minda_sales/model/remark_type_model.dart';
import 'package:minda_sales/model/report_employee_list_model.dart';
import 'package:minda_sales/model/report_history_model.dart';
import '../error/api_error.dart';
import '../model/day_checkinout_model.dart';
import '../model/employee_list_model.dart';
import '../pages/address.dart';
import 'constant.dart';

class LocationService {

  /// Add check-in check-out screen api

  Future<String?> getFindLocation(String token, String userId, String inputType, file,String custCode, String custName, String remark, String remarkType, String purpose)async{
    const url = "${root}dashboard/locationfind";

    final bytes = Io.File(file).readAsBytesSync();
    String img64 = base64Encode(bytes);

    String getBase64FileExtension(String img64) {
      switch (img64.characters.first) {
        case '/':
          return 'jpeg';
        case 'i':
          return 'png';
        case 'R':
          return 'gif';
        case 'U':
          return 'webp';
        case 'J':
          return 'pdf';
        default:
          return 'unknown';
      }
    }
    String type = getBase64FileExtension(img64);



    try{

      final location = await Geolocator.getCurrentPosition();
      final results = await placemarkFromCoordinates(location.latitude, location.longitude);
      var address = Address();
      if (results.isNotEmpty) {
        final placemark = results.first;
        print(placemark.toJson());
        address = Address.fromJson(placemark.toJson());

      }

      final body = {
        "token" : token,
        "user_id" : userId,
        "type" : inputType,
        "image" : "data:image/$type;base64,$img64",
        "latitude" : location.latitude,
        "longitude" : location.longitude,
        "cust_cd": custCode,
        "cust_name_ns" : custName,
        "remark" : remark,
        "remark_type" : remarkType,
        "purpose" : purpose,
        "address" :  address.street +
            " " +
            address.name +
            " " +
            address.subLocality +
            ' ' +
            address.locality +
            " " +
            address.postalCode,
      };
      print(body);
      final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);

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

  /// Check in-out list details

  Future<CheckInOutModel?> getAttendanceList(String token,String userId) async {
    const url = '${root}dashboard/checkinnout';
    final body = {
      "token" : token,
      "user_id" : userId
    };
    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);
    try {
      if (responseBody['status'] == true) {
        return CheckInOutModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    return const CheckInOutModel();
  }

  /// Day check in out service

  Future<DayCheckInOutModel?> getDayCheckInOutData(String token,String userId) async {
    const url = '${root}dashboard/daycheckinnout';
    final body = {
      "token" : token,
      "user_id" : userId
    };
    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);
    try {
      if (responseBody['status'] == true) {
        return DayCheckInOutModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    return const DayCheckInOutModel();
  }

  /// Day Start and end punch

  Future<String?> punchDayInOut(String token, String userId, String inputType,)async{
    const url = "${root}dashboard/daycheckinnoutentry";
    try{

      final location = await Geolocator.getCurrentPosition();
      final results = await placemarkFromCoordinates(location.latitude, location.longitude);
      var address = Address();
      if (results.isNotEmpty) {
        final placemark = results.first;
        print(placemark.toJson());
        address = Address.fromJson(placemark.toJson());
      }

      final body = {
        "token" : token,
        "user_id" : userId,
        "type" : inputType,
        "address" :  address.street +
            " " +
            address.name +
            " " +
            address.subLocality +
            ' ' +
            address.locality +
            " " +
            address.postalCode,
      };
      print(body);
      final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);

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


  Future<List<LocationDetailsModel>> getLocationListData(String token, String userId,String toDate,String fromDate,String custCode) async {
    const url = '${root}dashboard/checkinnoutdetails';
    final body = {
      "token" : token,
      "user_id" : userId,
      "to_date" : toDate,
      "frm_date" : fromDate,
      "cust_code" : custCode
    };
    print(url);
    print(body);
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => LocationDetailsModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// customer list in check in-out screen

  Future<List<EmployeeListModel>> getEmployeeList(String token,String userType, String userId) async {
    const url = '${root}dashboard/customerdetails';
    final body = {
      "token" : token,
      "type" : userType,
      "user_id" : userId,
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => EmployeeListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Remark type list in check in-out screen

  Future<List<RemarkTypeModel>> getRemarkType() async {
    const url = '${root}product/remarkcat';
    try {
      final response = await http.get(Uri.parse(url), headers: headers);

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => RemarkTypeModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Employee report list

  Future<List<ReportEmployeeListModel>> getEmployeeListData(String token, String userId) async {
    const url = '${root}dashboard/empuemp';
    final body = {
      "token" : token,
      "user_id" : userId,
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => ReportEmployeeListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Report history list

  Future<List<ReportHistoryModel>> getReportHistoryData(String token,String userId, String empCode,String type, String fromDate, String toDate) async {
    const url = '${root}dashboard/empreport';
    final body = {
      "token" : token,
      "user_id" : userId,
      "emp_code" : empCode,
      "remark_type" : type,
      "frm_date" : fromDate,
      "to_date" : toDate
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers,body: json.encode(body));

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => ReportHistoryModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  Future<DailyActivityModel?> getDailyActivityData(String token,String custCode,String date) async {
    const url = '${root}dashboard/daycheckinnoutdetail';
    final body = {
      "token" : token,
      "emp_cd" : custCode,
      "date" : date
    };
   // print(body);
    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);
   // print(responseBody);
    try {

      if (responseBody['status'] == true) {
        return DailyActivityModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    return const DailyActivityModel();
  }

  _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }
}