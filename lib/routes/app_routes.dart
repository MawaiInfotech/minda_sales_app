import 'package:flutter/cupertino.dart';
import 'package:minda_sales/pages/homePage.dart';

import '../pages/loginPage.dart';
import '../pages/login_page1.dart';

class AppRoutes {
  static const loginPage = '/login_page';
  static const homePage = '/home_page';
  static const loginPage1 = '/loginPage1';

  static Map<String, Widget Function(BuildContext)> getRoutes(BuildContext _) {
    return <String, Widget Function(BuildContext)>{
      loginPage1: (_) => const LoginPage1(),
      loginPage: (_) => const LoginPage(),
      homePage: (_) => const HomePage()
    };
  }
}
