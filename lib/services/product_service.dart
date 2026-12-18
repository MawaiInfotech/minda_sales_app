import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:minda_sales/model/cart_count_model.dart';
import 'package:minda_sales/model/cart_model.dart';
import 'package:minda_sales/model/category_model.dart';
import 'package:minda_sales/model/employee_list_model.dart';
import 'package:minda_sales/model/product_list_model.dart';
import 'package:minda_sales/model/scheme_list_model.dart';
import 'package:minda_sales/model/scheme_model.dart';
import 'package:minda_sales/model/sub_category_model.dart';
import '../error/api_error.dart';
import '../model/cart_employee_list_model.dart';
import 'constant.dart';
import 'package:http/http.dart' as http;

class ProductService {

  /// Product Category List Data

  Future<List<CategoryModel>> getCategoryData() async {
    const url = '${root}product/category';
    try {
      final response = await http.get(Uri.parse(url), headers: headers);
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => CategoryModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Product subcategory list data

  Future<List<SubCategoryModel>> getSubCategoryData(String token,String userId, String catCode) async {
    const url = '${root}product/subcategory';
    final body = {
      "token" : token,
      "user_id" : userId,
      "cate_cd" : catCode
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => SubCategoryModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Product List Data

  Future<List<ProductListModel>> getProductListData(String token, String userId,String custCode,String category,String subCategory, String segment) async {
    const url = '${root}product/get';
    final body = {
      "token" : token,
      "user_id" : userId,
      "cust_code" : custCode,
      "category" : category,
      "subcategory": subCategory,
      "segment": segment
    };
    // print(body);
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => ProductListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Add to Cart api

  Future<String?> addToCart(Map<String, dynamic> data)async{
    const url = "${root}product/cart";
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

  /// Cart product list data

  Future<CartModel?> getCartList(String token,String userId,String custCode) async {
    const url = '${root}product/cartview';
    final body = {
      "token" : token,
      "emp_code" : userId,
      "cust_code" : custCode
    };
    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);
    try {

      if (responseBody['status'] == true) {
        return CartModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    return const CartModel();
  }

  /// Remove from cart

  Future<String?> removeCartItem(String token, String userId, String cartId)async{
    const url = "${root}product/cartremove";
    final body = {
      "token" : token,
      "user_id" : userId,
      "cart_id" : cartId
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

  /// customers list

  Future<List<EmployeeListModel>> getEmployeeListData(String token, String userId, String type) async {
    const url = '${root}product/custmap';
    final body = {
      "token" : token,
      "user_id" : userId,
      "type" : type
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

  /// Customer list inside cart screen

  Future<List<CartEmployeeListModel>> getCartEmployeeListData(String token, String empCode) async {
    const url = '${root}product/cartviewshow';
    final body = {
      "token" : token,
      "emp_code" : empCode,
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

  /// Report Emp List

  Future<List<CartEmployeeListModel>> getReportEmployeeListData(String token, String empCode) async {
    const url = '${root}dashboard/emplistofreport';
    final body = {
      "token" : token,
      "empcode" : empCode,
    };
    print(body);
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      print(responseBody);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => CartEmployeeListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Place order api

  Future<String?> orderConfirmation(String token, String empCode, String custCode,String name, String address,
      String city, String stateName, String pinCode, String country)async{
    const url = "${root}order/confirmation";
    final body = {
      "token" : token,
      "emp_code" : empCode,
      "cust_code" : custCode,
      "ship_name": name,
      "ship_address" : address,
      "ship_city": city,
      "ship_state": stateName,
      "ship_pincode": pinCode,
      "ship_country": country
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

  /// cart data count

  Future<CartCountModel?> getCartCountData(String token,String userId, String custCode) async {
    const url = '${root}product/cartcount';
    final body = {
      "token" : token,
      "user_id" : userId,
      "cust_cd" : custCode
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

  Future<List<SchemeListModel>> getSchemeList(String token, String schemeId,String partNo) async {
    const url = '${root}product/schemedetails';
    final body = {
      "token" : token,
      "scheme_id" : schemeId,
      "part_no" : partNo
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => SchemeListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Schemes

  Future<List<SchemeModel>> getSchemes() async {
    const url = '${root}dashboard/schemedetails';
    try {
      final response = await http.get(Uri.parse(url), headers: headers,);
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => SchemeModel.fromJson(e)).toList();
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