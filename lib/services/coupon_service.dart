import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:minda_sales/model/coupon_details_model.dart';
import 'package:http/http.dart' as http;
import 'package:minda_sales/model/coupon_pdf_model.dart';
import '../error/api_error.dart';
import 'constant.dart';

class CouponService{

  Future<List<CouponDetailsModel>> getCouponDetailsData(String token, String userId) async {
    const url = '${root}dashboard/coupondetails';
    final body = {
      "token" : token,
      "user_id" : userId,
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => CouponDetailsModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Scan Coupon

  Future<String?> scanCoupon(String token, String couponCode, )async{
    const url = "${root}dashboard/scanCoupon";
    final body = {
      "token" : token,
      "cupon_id" : couponCode,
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
      _handleError(e);
    }
    return null;
  }

  ///Register Existing user

  Future<String?> expoRegister(String token, String userId, String phoneNumber)async{
    const url = "${root}dashboard/existinguserreg";
    final body = {
      "token" : token,
      "user_id" : userId,
      "phn_no" : phoneNumber,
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

  ///download url

  Future<CouponPdfDownloadMode?> getASRPdfUrl(Map<String, dynamic> data) async {
    const url = '${root}accountStatementPdf';
    final body = data;
    final response = await http.post(Uri.parse(url),body: json.encode(body) ,headers: headers);
    final responseBody = json.decode(response.body);
    try {

      if(responseBody["status"] == true) {
        return CouponPdfDownloadMode.fromJson(responseBody["download_url"]);
      }else{
        throw ApiError.fromResponse(responseBody['msg']);
      }
    }
    catch (e) {
      _handleError(e);
    }
    return const CouponPdfDownloadMode();
  }

  _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }
}