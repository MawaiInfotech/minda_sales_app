

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../error/api_error.dart';
import 'constant.dart';

class ForgetPasswordService{

  Future<String?> forgetPassword(String userId)async{
    const url = "${root}forgetPswd";
    final body = {
      "user_id" : userId
    };
    // print(body);
    final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true){

        return responseBody["message"];
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      print(e);
      _handleError(e);
    }
    return null;
    // return const ApplyBiddingModel();

  }

  Future<String?> otpVerify(String userId,String otp)async{
    const url = "${root}verifyOtpforreset";
    final body = {
      "user_id" : userId,
      "otp" : otp
    };
    // print(body);
    final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true){

        return responseBody["message"];
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      print(e);
      _handleError(e);
    }
    return null;
    // return const ApplyBiddingModel();

  }

  Future<String?> updatePassword(String userId,String password, String confPassword)async{
    const url = "${root}setNewPassword";
    final body = {
      "user_id" : userId,
      "newpassword" : password,
      "conpassword" : confPassword
    };
    // print(body);
    final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true){

        return responseBody["message"];
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      print(e);
      _handleError(e);
    }
    return null;
    // return const ApplyBiddingModel();

  }

  _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }

}