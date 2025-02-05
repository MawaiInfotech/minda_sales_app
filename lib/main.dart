import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_badge_control/flutter_app_badge_control.dart';
import 'package:hive/hive.dart';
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
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/services/wishlist_service.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'model/login_model.dart';

final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;


Future<void> main() async {
  HttpOverrides.global = MyHttpOverrides();

  WidgetsFlutterBinding.ensureInitialized();

 //  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  // Pass all uncaught errors from the framework to Crashlytics.
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  final directory = await path_provider.getApplicationDocumentsDirectory();


  // Request permission to display notifications (if not already granted)
  _firebaseMessaging.requestPermission();

 


  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    FlutterAppBadgeControl.removeBadge();
    if (message.data['url'] == 'complain' ) {
      navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => ComplainProgressPage(message.data['complain_id'])));
    }
    if (message.data['url'] == 'scheme' ) {
      navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => const SchemePage()));
    }
    if(message.data['url'] == 'product'){
      navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => const ProductCategoryPage()));

    }if(message.data['url'] == 'webinar'){
      navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => const EventPage()));

    }if(message.data['url'] == 'order'){
      navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => const OrderHistoryPage()));
    }
  });

  Hive
    ..init(directory.path)
    ..registerAdapter(LoginModelAdapter());

  await Hive.openBox(kPrefsBox);
  await Hive.openBox('login_box');
  await Hive.openBox('userFrom');

  final loginService = LoginService();
  final myApp = MultiProvider(
    providers: [
    Provider<LoginService>(create: (_) => loginService),
    Provider<HomePageService>(create: (_) => HomePageService()),
    Provider<ProductService>(create:(_) => ProductService()),
    Provider<OrderService>(create:(_) => OrderService()),
    Provider<LocationService>(create:(_) => LocationService()),
    Provider<WishlistService>(create:(_) => WishlistService()),
    Provider<ForgetPasswordService>(create:(_) => ForgetPasswordService()),
    Provider<FeedbackService>(create:(_) => FeedbackService()),
    Provider<ProfileService>(create:(_) => ProfileService()),
      Provider<CouponService>(create: (_) => CouponService())
  ],
    child: MyApp(),
  );
  runApp(myApp);
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}