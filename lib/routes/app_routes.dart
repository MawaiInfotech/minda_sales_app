import 'package:flutter/cupertino.dart';
import 'package:minda_sales/app.dart';
import 'package:minda_sales/pages/homePage.dart';
import 'package:minda_sales/pages/product_page.dart';
import '../pages/navigation_page.dart';
import '../pages/login_page.dart';


class AppRoutes {
  static const loginPage = '/login_page';
  static const homePage = '/home_page';
  static const navigationPage = '/navigationPage';
  static const productDetailPage = '/productDetailPage';
  static const splashScreenPage = '/splashScreenPage';


  static Map<String, Widget Function(BuildContext)> getRoutes(BuildContext _) {
    return <String, Widget Function(BuildContext)>{
      homePage: (_) => const HomePage(),
      navigationPage: (_) => const NavigationPage(),
      productDetailPage: (_) => const ProductPage(),
      splashScreenPage: (_) => SplashScreen()
    };
  }
}
