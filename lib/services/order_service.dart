

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:minda_sales/model/cart_address_model.dart';
import 'package:minda_sales/model/order_details_model.dart';
import 'package:minda_sales/model/order_history_model.dart';
import 'package:minda_sales/model/pending_order_pdf_model.dart';
import 'package:minda_sales/model/pending_qty_model.dart';
import '../error/api_error.dart';
import '../model/cart_count_model.dart';
import '../model/employee_list_model.dart';
import 'constant.dart';


class OrderService{

  /// Order history list data

  Future<List<OrderHistoryModel>> getOrderHistoryData(
      String page,
      String token,
      String userId,
      ) async {
    final url = '${root}order/orderview?page=$page';

    final body = {
      "token": token,
      "user_id": userId,
    };

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );

      final responseBody = jsonDecode(response.body);

      if (responseBody["status"] == true) {
        final itemList = responseBody["data"] as List;
        return itemList
            .map((e) => OrderHistoryModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      _handleError(e);
    }

    return [];
  }

  /// ordered product details

  Future<OrderDetailsModel?> getOrderDetailsList(String token,String orderId) async {
    const url = '${root}order/orderviewitem';
    final body = {
      "token" : token,
      "order_id" : orderId
    };
    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);
    try {

      if (responseBody['status'] == true) {
        return OrderDetailsModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    return const OrderDetailsModel();
  }

  /// Update/Change order quantity

  Future<String?> updateProductDetails(String token, String lineId, String type, String quantity)async{
    const url = "${root}order/changeitemdetail";
    final body = {
      "token" : token,
      "line_id" : lineId,
      "type" : type,
      "qty" : quantity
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

  /// shipping address details api

  Future<CartAddressModel?> getAddress(String token, String custCode)async{
    const url = "${root}order/findshipaddress";
    final body = {
      "token" : token,
      "cust_code" : custCode
    };
    final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true){
        return CartAddressModel.fromJson(responseBody["data"]);
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      _handleError(e);
    }
    return const CartAddressModel();
  }

  /// Pending order count

  Future<CartCountModel?> getPendingOrderQtyData(String token,String userId) async {
    const url = '${root}order/pendordercount';
    final body = {
      "token" : token,
      "user_id" : userId
    };
    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);
    try {

      if (responseBody['status'] == true) {
        return CartCountModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    return const CartCountModel();
  }

  /// Pending order employee list

  Future<List<EmployeeListModel>> getPendingOrderEmployeeList(String token, String userId, String userType) async {
    const url = '${root}order/pendingorderLovetails';
    final body = {
      "token" : token,
      "type" : userType,
      "user_id" : userId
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

  /// pending order list data

  Future<List<PendingQtyModel>> getPendingQtyList(String token, String userId, String custCode) async {
    const url = '${root}order/pendorderdet';
    final body = {
      "token" : token,
      "user_id" : userId,
      "cust_cd" : custCode
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => PendingQtyModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// pending order pdf download api

  Future<PendingOrderPdfModel?> getPendingOrderPdf(String token, String userId, String custCode)async{
    const url = "${root}order/pendorderpdf";
    final body = {
      "token" : token,
      "user_id" : userId,
      "cust_cd" : custCode
    };

    final response = await http.post(Uri.parse(url), body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true){
        return PendingOrderPdfModel.fromJson(responseBody);
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      _handleError(e);
    }
    return const PendingOrderPdfModel();

  }

  Future<PendingOrderPdfModel?> getAgingPdf(String token, String userId, String custCode)async{
    const url = "${root}order/aggingexcel";
    final body = {
      "token" : token,
      "user_id" : userId,
      "cust_code" : custCode
    };

    final response = await http.post(Uri.parse(url), body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true){
        return PendingOrderPdfModel.fromJson(responseBody);
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      _handleError(e);
    }
    return const PendingOrderPdfModel();

  }

  Future<PendingOrderPdfModel?> getReportExcel(String token, String custCode,String fDate,String tDate)async{
    const url = "${root}order/empreportgexcel";
    final body = {
      "token" : token,
      "cust_code" : custCode,
      "frm_date" : fDate,
      "to_date" : tDate
    };
    final response = await http.post(Uri.parse(url), body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true){
        return PendingOrderPdfModel.fromJson(responseBody);
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      _handleError(e);
    }
    return const PendingOrderPdfModel();

  }

  void _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }
}

