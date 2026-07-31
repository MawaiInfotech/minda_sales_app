import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:minda_sales/model/aging_model.dart';
import 'package:minda_sales/model/catalogue_model.dart';
import 'package:minda_sales/model/city_list_model.dart';
import 'package:minda_sales/model/dashboard_model.dart';
import 'package:minda_sales/model/event_model.dart';
import 'package:minda_sales/model/holiday_model.dart';
import 'package:minda_sales/model/ledger_model.dart';
import 'package:minda_sales/model/network_details_model.dart';
import 'package:minda_sales/model/newletter_model.dart';
import 'package:minda_sales/model/newsletter_year_model.dart';
import 'package:minda_sales/model/outstanding_model.dart';
import 'package:minda_sales/model/popup_detail_model.dart';
import 'package:minda_sales/model/popup_media_model.dart';
import 'package:minda_sales/model/popup_model.dart';
import 'package:minda_sales/prefbox.dart';
import '../error/api_error.dart';
import '../model/state_code_model.dart';
import 'constant.dart';
import 'package:http/http.dart' as http;

class HomePageService {

  /// Home Page Data

  Future<DashboardModel?> getHomePageData() async {
    final url = '${root}dashboard/home/$userCode';
    print("$userCode");
    try {
      final response = await http.get(Uri.parse(url), headers: headers);
      final responseBody = json.decode(response.body);
      return DashboardModel.fromJson(responseBody);
    } catch (e) {
      _handleError(e);
    }
    return null;
  }

  /// Catalogue List Data

  Future<List<CatalogueModel>> getCatalogueData() async {
    const url = '${root}dashboard/catalogue';
    try {
      final response = await http.get(Uri.parse(url), headers: headers);

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => CatalogueModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Newsletter year list

  Future<NewsletterYearModel?> getNewsletterYearList() async {
    const url = '${root}years';
    final response = await http.get(Uri.parse(url),headers: headers);
    final responseBody = json.decode(response.body);
  //   print(responseBody);
    try {

      if(responseBody["status"] == true) {
        return NewsletterYearModel.fromJson(responseBody);
      }else{
        throw ApiError.fromResponse(responseBody['message']);
      }
    }
    catch (e) {
      //     print(e);
      _handleError(e);
    }
    return const NewsletterYearModel();
  }

  /// Newsletter List Data

  Future<List<NewletterModel>> getNewletterData(String token, String year) async {
    const url = '${root}dashboard/newletter';
    final body = {
      "token" : token,
      "year" : year
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers,body: json.encode(body));

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => NewletterModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }



  /// Popup Model data after login

  Future<List<PopUpModel>> getPopupData() async {
    const url = '${root}product/popdata';
    try {
      final response = await http.get(Uri.parse(url), headers: headers);
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => PopUpModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Product details api inside popup details screen

  Future<PopUpDetailModel?> getPopUpDetail(String token, String userId, String partNo,String custCode) async {
    const url = '${root}product/popdatadetail';
    final body = {
      "token" : token,
      "user_id" : userId,
      "part_no" : partNo,
      "cust_code" : custCode
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        return PopUpDetailModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    return null;
  }

  /// Holiday List Data

  Future<List<HolidayModel>> getHolidayData() async {
    const url = '${root}dashboard/holidays';
    try {
      final response = await http.get(Uri.parse(url), headers: headers);

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => HolidayModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// City list according to state inside minda silca network screen

  Future<List<CityListModel>> getCityList(String token, String stateCode, String type) async {
    const url = '${root}statetocity';
    final body = {
      "token" : token,
      "state_cd" : stateCode,
      "type" : type
    };

    // print(body);

    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => CityListModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Network dealer and silca point inside details

  Future<List<NetworkDetailsModel>> getNetworkDetails(String token, String userType, String stateCode, String cityCode) async {
    const url = '${root}dashboard/networkdetails';
    final body = {
      "token" : token,
      "type" : userType,
      "state_cd" : stateCode,
      "city_cd" : cityCode
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => NetworkDetailsModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Outstanding Data Details

  Future<OutstandingModel?> getOutStandingData(String token,String userId,String custCode) async {
    const url = '${root}dashboard/outstandingdetails';
    final body = {
      "token" : token,
      "user_id" : userId,
      "cust_code" : custCode
    };
    final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
    final responseBody = json.decode(response.body);
    try {

      if (responseBody['status'] == true) {
        return OutstandingModel.fromJson(responseBody);
      }
    } catch (e) {
      _handleError(e);
    }
    // return [];
    return const OutstandingModel();
  }

  /// Aging Data Details

  Future<List<AgingModel>> getAgingData(String token,String userId,) async {
    const url = '${root}dashboard/custaggingdetails';
    final body = {
      "token" : token,
      "cust_code" : userId
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => AgingModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    // return [];
    return [];
  }

  /// State List Inside Minda Network Screen

  Future<List<StateCodeModel>> getStateCode() async {
    const url = '${root}statecdfrNetwork';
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

  /// Product details Media , Info and broucher links and details

  Future<List<PopupMediaModel>> getPopupMedia(String token, String partId, String type) async {
    const url = '${root}product/popdatadetailpartinner';
    final body = {
      "token" : token,
      "part_id" : partId,
      "type" : type
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => PopupMediaModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }

  /// Webinar Data List Service

  Future<List<EventModel>> getEventList(String token, String date) async {
    const url = '${root}dashboard/webinardetail';
    final body = {
      "token" : token,
      "date" : date
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => EventModel.fromJson(e)).toList();
      }
    }
    catch (e) {
      _handleError(e);
    }
    return [];
  }

  Future<String?> decreaseBadgeCount(String token, String frbToken )async{
    const url = "${root}dashboard/decreasebadgecount";
    final body = {
      "token" : token,
      "frb_token" : frbToken,
    };
  //  print(body);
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

  /// Ledger List

  Future<List<LedgerModel>> getLedgerData(String token, String userId) async {
    const url = '${root}order/ledgerdetails';
    final body = {
      "token" : token,
      "user_id" : userId,
      "type" : userType
    };
    try {
      final response = await http.post(Uri.parse(url), headers: headers,body: json.encode(body));

      final responseBody = json.decode(response.body);
      if (responseBody['status'] == true) {
        final itemList = responseBody['data'] as List;
        return itemList.map((e) => LedgerModel.fromJson(e)).toList();
      }
    } catch (e) {
      _handleError(e);
    }
    return [];
  }


  void _handleError(var e) {
    if (e is String) throw e;
    if (e is SocketException) throw ApiError.internet();
    if (e is TimeoutException) throw ApiError.timeOut();
    if (e is ApiError) throw e;
    throw ApiError.unKnown();
  }
}