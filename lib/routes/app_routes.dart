import 'package:flutter/cupertino.dart';
import 'package:minda_sales/pages/homePage.dart';
import 'package:minda_sales/pages/signup_page4.dart';
import '../pages/navigation_page.dart';
import '../pages/loginPage.dart';
import '../pages/login_page1.dart';
import '../pages/login_page2.dart';
import '../pages/login_page3.dart';
import '../pages/login_page4.dart';
import '../pages/signup_page.dart';
import '../pages/signup_page1.dart';
import '../pages/signup_page2.dart';

class AppRoutes {
  static const loginPage = '/login_page';
  static const homePage = '/home_page';
  //static const navigationPage = '/navigationPage';
  static const loginPage1 = '/loginPage1';
  static const loginPage2 = '/loginPage2';
  static const loginPage3 = '/loginPage3';
  static const loginPage4 = '/loginPage4';
  static const signupPage4 = '/signupPage4';
  static const signupPage2 = '/signupPage2';
  static const signupPage1 = '/signupPage1';
  static const signupPage = '/signupPage';

  static Map<String, Widget Function(BuildContext)> getRoutes(BuildContext _) {
    return <String, Widget Function(BuildContext)>{
      loginPage1: (_) => const LoginPage1(),
      loginPage: (_) => const LoginPage(),
      loginPage2: (_) => const LoginPage2(),
      homePage: (_) => const HomePage(),
     // navigationPage: (_) => NavigationPage(),
      loginPage3: (_) => const LoginPage3(),
      loginPage4: (_) => const LoginPage4(),
      signupPage4: (_) => const SignupPage4(),
      signupPage2: (_) => const SignupPage2(),
      signupPage1: (_) => const SignupPage1(),
      signupPage: (_) => const SignupPage(),
    };
  }
}
