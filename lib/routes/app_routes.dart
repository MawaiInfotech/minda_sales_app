import 'package:flutter/cupertino.dart';
import 'package:minda_sales/pages/homePage.dart';

import '../pages/loginPage.dart';

class AppRoutes {
  static const loginPage = '/login_page';
  static const homePage = '/home_page';

  static Map<String, Widget Function(BuildContext)> getRoutes(BuildContext _) {
    return <String, Widget Function(BuildContext)>{
      loginPage: (_) => const LoginPage(),
      homePage: (_) => const HomePage()
    };
  }
}
