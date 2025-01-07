import 'dart:async';
import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import "package:http/http.dart" as http;
import '../error/api_error.dart';
import '../prefbox.dart';
import 'constant.dart';

class FirebaseNotificationsService {
  static final plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init(String user, String userToken) async {
    // -- setting up
    plugin.initialize(settings);
    // asking for permission
    final result = await FirebaseMessaging.instance.requestPermission();
    if (result.authorizationStatus != AuthorizationStatus.denied) {
      // when a notification is sent while the app is on the foreground.
      FirebaseMessaging.onMessage.listen(_showMessage);
      // when token is refreshed
      FirebaseMessaging.instance.onTokenRefresh.listen(_updateToken);

      // -- updating the token
      await _updateToken(user,userToken);
    } else {

    }
  }

  static void _showMessage(RemoteMessage message) async {
    final notification = message.notification;
    if (notification != null) {
      final id = DateTime.now().microsecond;

      const notificationBadge = true;
      // print(notification.title);

      await plugin.show(id, notification.title, notification.body, notificationDetails, payload: notification.apple?.badge);
    }
  }

  static Future<void> _updateToken( String? customerCode,[String? token]) async {
    late final String? _token;

    _token = await FirebaseMessaging.instance.getToken();
    // print( "Token Firebase $_token");
    if (_token == null) throw "Token is null";

    final url = Uri.parse("${root}dashboard/pshnotificationfbtoken");

    final data = {"token": token, "user_id": customerCode, "frb_token" : _token};

    final encoded = jsonEncode(data);

    try {
      await http.post(url, headers: headers, body: encoded);
      await prefsBox.put(kFrbToken, _token);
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
    defaultPresentBadge: true,),
);

const notificationDetails = NotificationDetails(
    android: AndroidNotificationDetails( "com.mindaSalesMawai.mindaSales", "Minda Slica"),
    iOS: DarwinNotificationDetails(
      sound: 'default',
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ));