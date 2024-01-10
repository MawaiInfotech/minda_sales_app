import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:minda_sales/model/dashboard_model.dart';
import 'package:minda_sales/prefbox.dart';
import '../error/api_error.dart';
import 'constant.dart';
import 'package:http/http.dart' as http;

class HomePageService {

  Future<DashboardModel?> getLeaveData() async {
    final url = '${root}dashboard/home/'+ userCode;
    try {
      final response = await http.get(Uri.parse(url), headers: headers);
      final responseBody = json.decode(response.body);
      return DashboardModel.fromJson(responseBody);
    } catch (e) {
      print(e);
      _handleError(e);
    }
    return null;
  }

  _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }
}