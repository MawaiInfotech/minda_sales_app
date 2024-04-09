import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:minda_sales/model/wishlist_view_model.dart';
import 'package:minda_sales/model/wl_employee_list_model.dart';
import '../error/api_error.dart';
import 'constant.dart';
import 'package:http/http.dart' as http;

class WishlistService{

  /// Wishlisted Data List

  Future<List<WishlistViewModel>> getWishlistData(String token,String userId, String customerCode) async {
    const url = '${root}product/wishlistview';
    final body = {
      "token" : token,
      "user_id" : userId,
      "cust_code" : customerCode
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers,body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => WishlistViewModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Add to wishlist

  Future<String?> addToWishlist(Map<String, dynamic> data)async{
    const url = "${root}product/wishlistadd";
    final body = data;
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

  /// Remove from wishlist

  Future<String?> removeWishlist(Map<String, dynamic> data)async{
    const url = "${root}product/wishlistremove";
    final body = data;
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

  /// Customers list on wishlist screen

  Future<List<WlEmployeeListModel>> getWishListEmployeeListData(String token, String userId) async {
    const url = '${root}product/wishlistcustomer';
    final body = {
      "token" : token,
      "user_id" : userId,
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => WlEmployeeListModel.fromJson(e)).toList();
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