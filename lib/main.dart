import 'dart:io';
import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive/hive.dart';
import 'package:minda_sales/pages/complain_history_page.dart';
import 'package:minda_sales/pages/complain_progress_page.dart';
import 'package:minda_sales/pages/event_page.dart';
import 'package:minda_sales/pages/order_history_page.dart';
import 'package:minda_sales/pages/product_category_page.dart';
import 'package:minda_sales/pages/scheme_page.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/coupon_service.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/forget_password_service.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/services/iot_service.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/services/service_report_service.dart';
import 'package:minda_sales/services/wishlist_service.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'model/login_model.dart';

final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

Future<void> main() async {
  HttpOverrides.global = MyHttpOverrides();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  FlutterError.onError = (FlutterErrorDetails details) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(details);
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(
      error,
      stack,
      fatal: true,
    );

    return true;
  };

  final directory = await path_provider.getApplicationDocumentsDirectory();
  Hive
    ..init(directory.path)
    ..registerAdapter(LoginModelAdapter());

  await Hive.openBox(kPrefsBox);
  await Hive.openBox('login_box');
  await Hive.openBox('userFrom');

  await _initLocalNotifications();
  await _setupFirebaseMessaging();

  runApp(MultiProvider(
    providers: [
      Provider<LoginService>(create: (_) => LoginService()),
      Provider<HomePageService>(create: (_) => HomePageService()),
      Provider<ProductService>(create: (_) => ProductService()),
      Provider<OrderService>(create: (_) => OrderService()),
      Provider<LocationService>(create: (_) => LocationService()),
      Provider<WishlistService>(create: (_) => WishlistService()),
      Provider<ForgetPasswordService>(create: (_) => ForgetPasswordService()),
      Provider<FeedbackService>(create: (_) => FeedbackService()),
      Provider<ProfileService>(create: (_) => ProfileService()),
      Provider<CouponService>(create: (_) => CouponService()),
      Provider<ServiceReportService>(create: (_) => ServiceReportService()),
      Provider<IotService>(create: (_) => IotService()),
    ],
    child: MyApp(),
  ));
}

Future<void> _initLocalNotifications() async {
  const AndroidInitializationSettings initializationSettingsAndroid =
  AndroidInitializationSettings('@mipmap/ic_launcher');

  const DarwinInitializationSettings initializationSettingsIOS =
  DarwinInitializationSettings();

  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
    iOS: initializationSettingsIOS,
  );

  await flutterLocalNotificationsPlugin.initialize(initializationSettings);
}

Future<void> _setupFirebaseMessaging() async {
  await _firebaseMessaging.requestPermission();

  // Foreground notifications
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    if (notification != null && android != null) {
      flutterLocalNotificationsPlugin.show(
        notification.hashCode,
        notification.title,
        notification.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'channel_id', // must be same if you want to manage channel
            'High Priority Notifications',
            channelDescription: 'This channel is used for important notifications.',
            importance: Importance.max,
            priority: Priority.high,
            showWhen: true,
          ),
        ),
      );
    }
  });

  // App opened from background
  FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageNavigation);

  // App opened from terminated
  RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleMessageNavigation(initialMessage);
    });
  }
}

void _handleMessageNavigation(RemoteMessage message) {
  // FlutterAppBadger.removeBadge();

  final data = message.data;
  final nav = navigatorKey.currentState;
 //  print("FCM tapped: ${data['url']}");
  //print("FCM tapped: ${data['complain_id']}");

  if (data['url'] == 'complain') {
    if(data['complain_id'] != "NA") {
      nav?.pushReplacement(MaterialPageRoute(builder: (_) => ComplainProgressPage(data['complain_id'])));
    }
    else{
      nav?.pushReplacement(MaterialPageRoute(builder: (_) => ComplainHistoryPage()));

    }
  }
  else if (data['url'] == 'scheme') {
    nav?.pushReplacement(MaterialPageRoute(builder: (_) => const SchemePage()));
  } else if (data['url'] == 'product') {
    nav?.pushReplacement(MaterialPageRoute(builder: (_) => const ProductCategoryPage()));
  } else if (data['url'] == 'webinar') {
    nav?.pushReplacement(MaterialPageRoute(builder: (_) => const EventPage()));
  } else if (data['url'] == 'order') {
    nav?.pushReplacement(MaterialPageRoute(builder: (_) => const OrderHistoryPage()));
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}