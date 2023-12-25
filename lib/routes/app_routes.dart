import 'package:flutter/cupertino.dart';
import 'package:minda_sales/pages/homePage.dart';
import '../pages/navigation_page.dart';
import '../pages/loginPage.dart';
import '../pages/login_page1.dart';
import '../pages/login_page2.dart';
import '../pages/login_page3.dart';
import '../pages/login_page4.dart';

class AppRoutes {
  static const loginPage = '/login_page';
  static const homePage = '/home_page';
  //static const navigationPage = '/navigationPage';
  static const loginPage1 = '/loginPage1';
  static const loginPage2 = '/loginPage2';
  static const loginPage3 = '/loginPage3';
  static const loginPage4 = '/loginPage4';

  static Map<String, Widget Function(BuildContext)> getRoutes(BuildContext _) {
    return <String, Widget Function(BuildContext)>{
      loginPage1: (_) => const LoginPage1(),
      loginPage: (_) => const LoginPage(),
      loginPage2: (_) => const LoginPage2(),
      homePage: (_) => const HomePage(),
     // navigationPage: (_) => NavigationPage(),
      loginPage3: (_) => const LoginPage3(),
      loginPage4: (_) => const LoginPage4(),
    };
  }
}
