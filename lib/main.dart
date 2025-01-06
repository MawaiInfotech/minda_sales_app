import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:minda_sales/pages/complain_progress_page.dart';
import 'package:minda_sales/pages/event_page.dart';
import 'package:minda_sales/pages/order_history_page.dart';
import 'package:minda_sales/pages/product_category_page.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/services/coupon_service.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/firebasenotification_service.dart';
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


Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (message.data['url'] == 'complain') {
  navigatorKey.currentState?.pushNamed('/complainHistoryPage');
  }
}


Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  // Pass all uncaught errors from the framework to Crashlytics.
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  final directory = await path_provider.getApplicationDocumentsDirectory();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Set up Firebase Messaging
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {

    final notification = message.notification;
    // Handle the received notification
    var count =notification?.title?.split(":");
    var countNotificationCount  = count?[0].trim();

    int badgeCount = int.tryParse(countNotificationCount ?? '') ?? 0;

    // Set the app badge count using the flutter_app_badger package
    // FlutterAppBadger.updateBadgeCount(badgeCount);
  });

  // Request permission to display notifications (if not already granted)
  _firebaseMessaging.requestPermission();

  // Configure Firebase Messaging for background handling
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);


  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    if (message.data['url'] == 'complain' ) {
      navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => ComplainProgressPage(message.data['complain_id'])));
    }
    if(message.data['url'] == 'product'){
      navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => ProductCategoryPage()));

    }if(message.data['url'] == 'webinar'){
      navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => EventPage()));

    }if(message.data['url'] == 'order'){
      navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => OrderHistoryPage()));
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

