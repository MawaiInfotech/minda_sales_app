import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:minda_sales/prefbox.dart';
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

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final directory = await path_provider.getApplicationDocumentsDirectory();

  Hive
    ..init(directory.path)
    ..registerAdapter(LoginModelAdapter());

  await Hive.openBox(kPrefsBox);
  await Hive.openBox('login_box');
  await Hive.openBox('userFrom');

  final loginService = LoginService();
  final myApp = MultiProvider(providers: [
    Provider<LoginService>(create: (_) => loginService),
    Provider<HomePageService>(create: (_) => HomePageService()),
    Provider<ProductService>(create:(_) => ProductService()),
    Provider<OrderService>(create:(_) => OrderService()),
    Provider<LocationService>(create:(_) => LocationService()),
    Provider<WishlistService>(create:(_) => WishlistService()),
    Provider<ForgetPasswordService>(create:(_) => ForgetPasswordService()),
    Provider<FeedbackService>(create:(_) => FeedbackService()),
    Provider<ProfileService>(create:(_) => ProfileService()),

  ],
    child:  const MyApp(),
  );
  runApp(myApp);
  // git
}

