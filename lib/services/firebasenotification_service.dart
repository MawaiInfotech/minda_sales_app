import 'dart:async';
import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import "package:http/http.dart" as http;
import '../error/api_error.dart';
import 'constant.dart';

class FirebaseNotificationsService {

  static final plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init(String user, String userToken) async {
    // -- setting up
    plugin.initialize(settings);
    // asking for permission
    final result = await FirebaseMessaging.instance.requestPermission();
    print( "Heloo this is token firebase result ${result.authorizationStatus}");
    if (result.authorizationStatus != AuthorizationStatus.denied) {
      // when a notification is sent while the app is on the foreground.
      FirebaseMessaging.onMessage.listen(_showMessage);
      // when token is refreshed
      FirebaseMessaging.instance.onTokenRefresh.listen(_updateToken);
      // -- updating the token
     // print( "User $user");
      await _updateToken(user,);

    } else {}
  }

  static void _showMessage(RemoteMessage message) async {

    final notification = message.notification;
    print( "Hello this is token firebase title $notification");
    if (notification != null) {

      final id = DateTime.now().microsecond;

      print( "Hello this is token firebase title ${notification.title}");

     const notificationBadge = true;

     // FlutterAppBadger.updateBadgeCount(3);
     //  var count =notification.title?.split(":");
     //  var countNotificationCount  = count?[0].trim();
     //  FlutterAppBadger.updateBadgeCount(int.parse(countNotificationCount!));
     // print(countNotificationCount);
      await plugin.show(id, notification.title, notification.body, notificationDetails, payload: notification.title);

      print(notificationBadge);
    }
  }

  static Future<void> _updateToken( String? customerCode,[String? token]) async {
    late final String? _token;
    if (token != null) {
      _token = token;
    } else {
      _token = await FirebaseMessaging.instance.getToken();
      print( "Token Firebase $_token");
    }
    if (_token == null) throw "Token is null";

    final url = Uri.parse("${root}dashboard/pshnotificationfbtoken");

    final data = {"token": "", "user_id": customerCode, "frb_token" : _token};

    final encoded = jsonEncode(data);

    try {
      await http.post(url, headers: headers, body: encoded);
    } catch (error) {
      throw ApiError;
    }
  }

}

const settings = InitializationSettings(
  android: AndroidInitializationSettings("@mipmap/ic_launcher"),
  iOS: DarwinInitializationSettings(
    requestCriticalPermission: true,
    requestBadgePermission:  true,
    defaultPresentBadge: true,
  ),
);

const notificationDetails = NotificationDetails(
    android: AndroidNotificationDetails(
        "com.mindaSalesMawai.mindaSales", "Minda Silca",
    priority: Priority.high,
      playSound: true,
      importance: Importance.high,

    ),
    iOS: DarwinNotificationDetails(
      sound: 'default',
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ));
