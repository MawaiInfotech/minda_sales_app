
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:io' as Io;
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:minda_sales/model/contact_model.dart';
import 'package:minda_sales/model/customer_category_model.dart';
import 'package:minda_sales/model/profile_model.dart';
import 'package:minda_sales/model/route_details_model.dart';
import '../error/api_error.dart';
import 'constant.dart';

class ProfileService{

  /// change/upload profile image

  Future<String?> uploadImage(String token, String userId, file)async{
    const url = "${root}profileimg";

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


    final body = {
      "token" : token,
      "user_id" : userId,
      "image" : "data:image/$type;base64,$img64"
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

  /// profile data of login user

  Future<ProfileModel?> getProfileData(String token, String userId)async{
    const url = "${root}profiledetail";
    final body = {
      "token" : token,
      "user_id" : userId
    };
    final response = await http.post(Uri.parse(url),body: json.encode(body), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true){
        return ProfileModel.fromJson(responseBody["data"]);
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      _handleError(e);
    }
    return const ProfileModel();
  }

  /// Add market route api

  Future<String?> addMarketRoute(String token, String empCode, String date,String toDate, String route, )async{
    const url = "${root}dashboard/emproutepln";
    final body = {
      "token" : token,
      "user_id" : empCode,
      "date" : date,
      "to_date": toDate,
      "route" : route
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

  /// edit market/route

  Future<String?> editMarketRoute(String token, String routeId,  String route, String fromDate,String toDate, )async{
    const url = "${root}dashboard/editemproutepln";
    final body = {
      "token" : token,
      "route_id" : routeId,
      "route" : route,
      "fr_date" : fromDate,
      "to_date" : toDate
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

  /// Customer Type List Data

  Future<List<CustomerCategoryModel>> getCustomerCategory() async {
    const url = '${root}custcategory';
    try {
      final response = await http.get(Uri.parse(url), headers: headers);

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => CustomerCategoryModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Employee Route Details List

  Future<List<RouteDetailsModel>> getRouteDetails(String token, String userId) async {
    const url = '${root}dashboard/emprplandetail';
    final body = {
      "token" : token,
      "user_id" : userId
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => RouteDetailsModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Approve route api

  Future<String?> approveRoute(String token, String routeId )async{
    const url = "${root}dashboard/emprplanapp";
    final body = {
      "token" : token,
      "route_id" : routeId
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

  /// Contact Details Data

  Future<ContactModel?> getContactData()async{
    const url = "${root}dashboard/contactdetail";
    final response = await http.get(Uri.parse(url), headers: headers);
    try{
      final responseBody = json.decode(response.body);
      if(responseBody["status"] == true){
        return ContactModel.fromJson(responseBody);
      }else{
        throw ApiError.fromResponse(responseBody["message"]);
      }
    }catch(e){
      _handleError(e);
    }
    return const ContactModel();

  }

  _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }
}