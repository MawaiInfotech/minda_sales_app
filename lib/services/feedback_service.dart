

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:io' as Io;
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:minda_sales/model/complain_employee_list_model.dart';
import 'package:minda_sales/model/complain_history_model.dart';
import 'package:minda_sales/model/complain_progress_model.dart';
import 'package:minda_sales/model/complain_subtype_model.dart';
import 'package:minda_sales/model/complain_terms_model.dart';
import 'package:minda_sales/model/feedback_user_type_model.dart';

import '../error/api_error.dart';
import '../model/employee_list_model.dart';
import 'constant.dart';

class FeedbackService{

  /// feedback customer type list

  Future<List<FeedbackUserTypeModel>> getUserType() async {
    const url = '${root}order/feedbackselecttype';
    try {
      final response = await http.get(Uri.parse(url), headers: headers);

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => FeedbackUserTypeModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [

    ];
  }

  /// feedback customer list according user type

  Future<List<EmployeeListModel>> getEmployeeList(String token, String userId, String userType) async {
    const url = '${root}dashboard/customerdetails';
    final body = {
      "token" : token,
      "type" : userType,
      "user_id" : userId
    };
    print(body);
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

  /// submit feedback api

  Future<String?> submitFeedback(String token, String custType, String custCode, String feedback,file,file1,file2,file3)async{
    const url = "${root}order/feedbackdetail";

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

    final bytes1 = Io.File(file1).readAsBytesSync();
    String img65 = base64Encode(bytes1);
    String type1 = getBase64FileExtension(img65);

    final bytes2 = Io.File(file2).readAsBytesSync();
    String img66 = base64Encode(bytes2);
    String type2 = getBase64FileExtension(img66);

    final bytes3 = Io.File(file3).readAsBytesSync();
    String img67 = base64Encode(bytes3);
    String type3 = getBase64FileExtension(img67);
    
    final body = {
      "token" : token,
      "cust_type" : custType,
      "cust_code" : custCode,
      "feedback" : feedback,
      "image1" : "data:image/$type;base64,$img64",
      "image2" : "data:image/$type1;base64,$img65",
      "image3" : "data:image/$type2;base64,$img66",
      "image4" : "data:image/$type3;base64,$img67"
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

  /// submit complaint api

  Future<String?> submitComplain(String token, String userId, String custType, String custCode, String feedback, String typeUser, String machineName, String serialNo,file,file1,file2,file3, String invNo, String subType,)async{

    const url = "${root}order/complaindetail";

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

    final bytes1 = Io.File(file1).readAsBytesSync();
    String img65 = base64Encode(bytes1);
    String type1 = getBase64FileExtension(img65);

    final bytes2 = Io.File(file2).readAsBytesSync();
    String img66 = base64Encode(bytes2);
    String type2 = getBase64FileExtension(img66);

    final bytes3 = Io.File(file3).readAsBytesSync();
    String img67 = base64Encode(bytes3);
    String type3 = getBase64FileExtension(img67);
  //  print("data:image/$type;base64,$img64");

    final body = {
      "token" : token,
      "user_id" : userId,
      "cust_type" : custType,
      "cust_code" : custCode,
      "complain" : feedback,
      "type" : typeUser,
      "srl_no" : serialNo,
      "part_no" : machineName,
      "image1" : "data:image/$type;base64,$img64",
      "image2" : "data:image/$type1;base64,$img65",
      "image3" : "data:image/$type2;base64,$img66",
      "image4" : "data:image/$type3;base64,$img67",
      "inv_no" :invNo,
      "sub_type" : subType
    };
    print(body);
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

  Future<List<ComplainEmployeeListModel>> getComplainEmployeeListData(String token, String userId) async {
    const url = '${root}order/complaincustname';
    final body = {
      "token" : token,
      "user_id" : userId,
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => ComplainEmployeeListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  Future<List<ComplainHistoryModel>>  getComplainHistoryData(String token,String complainType,String userType,String userId, String custCode, String status, String fromDate, String toDate) async {
    const url = '${root}order/complainhistory';
    final body = {
      "token" : token,
      "complain_type" : complainType,
      "type" : userType,
      "user_id" : userId,
      "cust_cd" : custCode,
      "status" : status,
      "frm_date" : fromDate,
      "to_date" : toDate
    };
    print(body);
    try {
      final response = await http.post(Uri.parse(url), headers: headers,body: json.encode(body));

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => ComplainHistoryModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  Future<String?> addComplainProgress(filePath,file,String token, String complainId, String status,String remark,String visible )async{
    const url = "${root}order/complaindetailadd";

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

    String? base64File;

    // Check if the file is selected
    if (filePath != null && filePath.isNotEmpty) {
      File file = File(filePath);

      // Ensure the file exists
      if (await file.exists()) {
        List<int> fileBytes = await file.readAsBytes();
        base64File = base64Encode(fileBytes);
      } else {
        throw Exception('File not found at the given path');
      }
    }
    final body = {
      "token" : token,
      "com_token" : complainId,
      "status" : status,
      "remark" : remark,
      "pdf" : base64File,
      "image" : "data:image/$type;base64,$img64",
      "visible_mode" : visible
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

  Future<String?> addComplainProgress1(filePath,String img,String token, String complainId, String status,String remark,String visible )async{
    const url = "${root}order/complaindetailadd";




    String? base64File;

    // Check if the file is selected
    if (filePath != null && filePath.isNotEmpty) {
      File file = File(filePath);

      // Ensure the file exists
      if (await file.exists()) {
        List<int> fileBytes = await file.readAsBytes();
        base64File = base64Encode(fileBytes);
      } else {
        throw Exception('File not found at the given path');
      }
    }
    final body = {
      "token" : token,
      "com_token" : complainId,
      "status" : status,
      "remark" : remark,
      "pdf" : base64File,
      "image" : img,
      "visible_mode" : visible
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

  Future<List<ComplainProgressModel>> getComplainProgressData(String token,String complainId,String type) async {
    const url = '${root}order/complaindetailview';
    final body = {
      "token" : token,
      "com_token" : complainId,
      "type" : type
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers,body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => ComplainProgressModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  Future<ComplainTermsModel?> getComplainTerms()async{
    const url = "${root}order/complaindescr";
    final response = await http.get(Uri.parse(url), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true){
        return ComplainTermsModel.fromJson(responseBody);
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      _handleError(e);
    }
    return const ComplainTermsModel();

  }

  Future<List<ComplainSubtypeModel>> getComplainSubtypeListData(String type) async {
     var url = '${root}order/complainsutype/$type';
     print(url);
    try {
      final response = await http.get(Uri.parse(url), headers: headers,);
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

  _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }
}