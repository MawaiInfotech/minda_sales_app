import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:minda_sales/services/constant.dart';
import '../error/api_error.dart';
import '../model/login_model.dart';
import '../prefbox.dart';
import 'package:http/http.dart' as http;

class LoginService{

  Future<LoginModel?> logIn(String userCode, String password) async {
    final data = {'user_id': userCode, 'user_pass': password};
    const url = '${root}login';
    try {
      final response = await http.post(Uri.parse(url), body: json.encode(data), headers: headers);
      final responseBody = json.decode(response.body);
      if (responseBody["status"] == true) {
        await prefsBox.put(kUserName, userCode);
        await prefsBox.put(kpassword, password);
        return LoginModel.fromJson(responseBody["data"]);
      } else {
        throw ApiError.fromResponse(responseBody['message']);
      }
    } catch (e, trace) {
      print("Error: $e");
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