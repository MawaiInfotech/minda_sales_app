import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:io' as Io;
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:minda_sales/model/device_chart_model.dart';
import 'package:minda_sales/model/iot_analytics_tabledata_model.dart';
import 'package:minda_sales/model/iot_machine_list_model.dart';
import 'package:minda_sales/model/profile_model.dart';
import 'package:minda_sales/model/service_report_list_model.dart';
import 'package:minda_sales/model/submit_service_report_model.dart';
import '../error/api_error.dart';
import '../model/cart_employee_list_model.dart';
import '../model/complain_subtype_model.dart';
import '../model/device_details_model.dart';
import '../model/device_info_model.dart';
import '../model/iot_dealer_list_model.dart';
import '../prefbox.dart';
import 'constant.dart';

class IotService {
  Future<List<IotMachineListModel>> getIotMachineList(String dealerId,String lsId) async {
    const url = '${root}iot/iot-machinelist';
    final body = {
      "token": token,
      "user_id": userCode,
      "user_type": userType,
      "dealer_id": dealerId,
      "ls_id": lsId,
    };
    print(body);
    try {
      final response = await http.post(Uri.parse(url),
          headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => IotMachineListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  Future<List<IotDealerListModel>> getIotDealerList() async {
    const url = '${root}iot/dealer-list';
    final body = {
      "token": token,
      "user_id": userCode,
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => IotDealerListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  Future<String?> addDevice(
      String mainId,String serialNo, String deviceId, String machineType,  String dealerId) async {
    const url = "${root}iot/add-machine";
    final body = {
      "token" : token,
      "machine_real_id":mainId,
      "serial_number":serialNo,
      "device_id":deviceId,
      "machine_type":machineType,
      // "motor_health":motorHealth,
      // "flat_cutter_health":fch,
      // "bit_cutter_health":bch,
      "user_id":userCode,
      "deller_id":dealerId
    };
    print(body);
    final response = await http.post(Uri.parse(url),
        body: json.encode(body), headers: headers);
    try {
      final responseBody = json.decode(response.body);

      if (responseBody["status"] == true) {
        return responseBody["message"];
      } else {
        throw ApiError.fromResponse(responseBody["message"]);
      }
    } catch (e) {
      _handleError(e);
    }
    return null;
  }

  Future<DeviceInfoModel?> getDeviceInfo(String machineId) async {
    const url = '${root}iot/iot-machinedata';
    final body = {
      "token" : token,
      "machineid": machineId,
    };
   // print(body);
    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);
  //  print(responseBody);
    try {

      if (responseBody['status'] == true) {
        return DeviceInfoModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    return const DeviceInfoModel();
  }

  Future<DeviceDetailsModel?> getDeviceDetails(String machineId) async {
    const url = '${root}iot/iot-machinedatainner-one';
    final body = {
      "token" : token,
      "machineid": machineId,
    };
   // print(body);
    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);
  //  print(responseBody);
    try {

      if (responseBody['status'] == true) {
        return DeviceDetailsModel.fromJson(responseBody["data"]);
      }
    } catch (e) {
      _handleError(e);
    }
    return const DeviceDetailsModel();
  }

  Future<DeviceChartModel?> getDeviceChartData(String machineId,String filter) async {
    const url = '${root}iot/iot-machinedatainner-two';
    final body = {
      "token" : token,
      "machineid": machineId,
      "filter": filter
    };
   // print(body);
    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);
  //  print(responseBody);
    try {

      if (responseBody['status'] == true) {
        return DeviceChartModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    return const DeviceChartModel();
  }

  Future<String?> switchMachine(String deviceId, String switchStatus)async{
    const url = "${root}iot/iot/machine-switch";
    final body = {
      "deviceid" : deviceId,
      "onoff1" : switchStatus
    };
   // print(body);
    final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
    //  print(responseBody);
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

  Future<IotAnalyticsTabledataModel?> getIotAnalyticsTabledata(String machineId,String fromDate,String toDate) async {
    const url = '${root}iot/iot-analytics-tabledata';
    final body = {
      "token" : token,
      "machineid" : machineId,
      "from_date" : fromDate,
      "to_date" : toDate
    };
    print(body);
    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);
    print(responseBody);
    try {

      if (responseBody['status'] == true) {
        return IotAnalyticsTabledataModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    return const IotAnalyticsTabledataModel();
  }

  Future<List<CartEmployeeListModel>> getIotDealerListData(String empCode) async {
    const url = '${root}iot/dealerlistbyemp';
    final body = {
      "token" : token,
      "empcode" : empCode,
    };

    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => CartEmployeeListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  Future<List<CartEmployeeListModel>> getIotLockSmithListData(String dealerId) async {
    const url = '${root}iot/userlistbyemp';
    final body = {
      "token" : token,
      "dealerid" : dealerId,
    };

    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => CartEmployeeListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }


  void _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }
}
