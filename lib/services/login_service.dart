import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:hive/hive.dart';
import 'package:minda_sales/services/constant.dart';
import '../error/api_error.dart';
import '../model/login_model.dart';
import '../prefbox.dart';
import 'package:http/http.dart' as http;

class LoginService{

  final _box = Hive.box('login_box');
  LoginModel? _loginModel;
  final _userFrom = Hive.box("userFrom");

  LoginService(){
    _loginModel = _box.get('user') as LoginModel?;
  }

  LoginModel? get getCurrentUser => _loginModel;
  String? get getUserCode => _loginModel!.userId;
  String? get getMobile => _loginModel!.password;

  Future<LoginModel?> logIn(String userCode, String password,[bool shouldRemember = false]) async {
    final data = {'user_id': userCode, 'user_pass': password};
    const url = '${root}login';
    try {
      final response = await http.post(Uri.parse(url), body: json.encode(data), headers: headers);
      final responseBody = json.decode(response.body);
      if (responseBody
      ["status"] == true) {
        _loginModel = LoginModel.fromJson(responseBody["data"]);
        await prefsBox.put(kUserName, userCode);
        await prefsBox.put(kpassword, password);
        if(shouldRemember)  await _box.put("user", _loginModel);
        return LoginModel.fromJson(responseBody["data"]);
      } else {
        throw ApiError.fromResponse(responseBody['message']);
      }
    } catch (e, trace) {
      _handleError(e);
    }
  }


  // Login OTP

  Future<String?> getLoginOTP(Map<String, dynamic>data) async {
    const url = '${root}verifyOtp';
    final body = data;
    try {
      final response = await http.post(Uri.parse(url), body: json.encode(body), headers: headers);
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        return responseBody ['message'];
      }else{
        throw ApiError.fromResponse(responseBody['message']);
      }
    } catch (e) {
      _handleError(e);
    }
  }

  _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }

}