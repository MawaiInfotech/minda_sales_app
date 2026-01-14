import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:io' as Io;
import 'package:flutter/cupertino.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive/hive.dart';
import 'package:minda_sales/model/signup_address_model.dart';
import 'package:minda_sales/model/state_code_model.dart';
import 'package:minda_sales/services/constant.dart';
import '../error/api_error.dart';
import '../model/login_model.dart';
import '../pages/address.dart';
import '../prefbox.dart';
import 'package:http/http.dart' as http;

import 'firebasenotification_service.dart';

class LoginService{

  final _box = Hive.box('login_box');
  LoginModel? _loginModel;
  var checkEX;

  LoginService(){
    _loginModel = _box.get('user') as LoginModel?;
  }

  LoginModel? get getCurrentUser => _loginModel;
  String? get getUserCode => _loginModel!.userId;
  String? get getMobile => _loginModel!.password;

  Future<LoginModel?> logIn(String userCode, String password,[bool shouldRemember = false]) async {
    final data = {'user_id': userCode, 'user_pass': password};
    const url = '${root}login';
    // print(data);
    try {
      final response = await http.post(Uri.parse(url), body: json.encode(data), headers: headers);
      final responseBody = json.decode(response.body);
     // print(responseBody);
      if (responseBody["status"] == true) {
        _loginModel = LoginModel.fromJson(responseBody["data"]);
       //  await prefsBox.put(kUserCode, userCode);
        await prefsBox.put(kpassword, password);
        checkEX = responseBody["checkexpo"];
          await prefsBox.put(kMobile, _loginModel?.mobNo);
        if(userCode == "MAWAI01"){
          await prefsBox.put(kToken, _loginModel?.token);
          await prefsBox.put(kUserName, _loginModel?.userName);
          await prefsBox.put(kUserType, _loginModel?.userType);
          await prefsBox.put(kUserCode, _loginModel?.userId);
          await prefsBox.put(kMobile, _loginModel?.mobNo);
          await prefsBox.put(kCheckExpo, checkEX);
          await FirebaseNotificationsService.init(userCode,token);
        }
        if(shouldRemember)  await _box.put("user", _loginModel);
        await FirebaseNotificationsService.init(userCode,token);

        return LoginModel.fromJson(responseBody["data"]);
      } else {
        throw ApiError.fromResponse(responseBody['message']);
      }
    } catch (e) {
      _handleError(e);
    }
    return null;
  }


  /// Verify login otp api

  Future<String?> getLoginOTP(Map<String, dynamic>data) async {
    const url = '${root}verifyOtp';
    final body = data;
    try {
      final response = await http.post(Uri.parse(url), body: json.encode(body), headers: headers);
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        await prefsBox.put(kToken, _loginModel?.token);
        await prefsBox.put(kUserName, _loginModel?.userName);
        await prefsBox.put(kUserType, _loginModel?.userType);
        await prefsBox.put(kMobile, _loginModel?.mobNo);
        await prefsBox.put(kUserCode, _loginModel?.userId);
        await prefsBox.put(kCheckExpo, checkEX);
        await FirebaseNotificationsService.init(userCode,token);
        return responseBody['message'];
      }else{
        throw ApiError.fromResponse(responseBody['message']);
      }
    } catch (e) {
      _handleError(e);
    }
    return null;
  }

  /// State Name and code in signup screen

  Future<List<StateCodeModel>> getStateCode() async {
    const url = '${root}statecode';
    try {
      final response = await http.get(Uri.parse(url), headers: headers);

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => StateCodeModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Customer Sign up api

  Future<String?> getSignUp(String token, String userId, String name, String mobileNo, String email, String city, String state, String pinCode, String address1, String busType,String shopName,String password,String remarks, file,file1)async{
    const url = "${root}signup";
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
        default :
          return 'unknown';
      }
    }
    String type = getBase64FileExtension(img64);
    final bytes1 = Io.File(file1).readAsBytesSync();
    String img65 = base64Encode(bytes1);
    String type1 = getBase64FileExtension(img65);

    final location = await Geolocator.getCurrentPosition();
    final results = await placemarkFromCoordinates(location.latitude, location.longitude);
    var address = Address();
    if (results.isNotEmpty) {
      final placemark = results.first;
      // print(placemark.toJson());
      address = Address.fromJson(placemark.toJson());

    }

    try{
      final body = {
        "token" : token,
        "user_id" : userId,
        "ls_name" : name,
        "mob_no" : mobileNo,
        "email_id" : email,
        "city" : city,
        "state" : state,
        "pin_code" : pinCode,
        "adress" : address1,
        "busi_type" : busType,
        "shop" : shopName,
        "password" : password,
        "remark" : remarks,
        "curr_location" :
           address.street +
            " " +
            address.name +
            " " +
            address.subLocality +
            ' ' +
            address.locality +
            " " +
            address.postalCode,
        "image1" :"data:image/$type;base64,$img64",
        "image2" : "data:image/$type1;base64,$img65"
      };
      final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true)
      {
        return responseBody["message"];
      }
      else
      {
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      _handleError(e);
    }
    return null;
  }

  /// Logout Api

  Future<String?> logout(String token, String userId)async{
    const url = "${root}logout";
    final body = {
      "token" : token,
      "user_id" : userId
    };
    final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true){
        return responseBody["message"];
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }
    catch(e){
      _handleError(e);
    }
    return null;
  }

  /// signup address details

  Future<SignupAddressModel?> getCurrentAddress(String token,) async {
    const url = '${root}dashboard/findgeolocation';
    final location = await Geolocator.getCurrentPosition();
    final body = {
      "token" : token,
      "latitude" : location.latitude,
      "longitude" : location.longitude
    };

    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);

    try {
      if (responseBody['status'] == true) {
        return SignupAddressModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    return const SignupAddressModel();
  }


  _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }

}