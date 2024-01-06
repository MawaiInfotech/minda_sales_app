import 'package:flutter/cupertino.dart';
import 'package:minda_sales/app.dart';
import 'package:minda_sales/pages/catalogue_page.dart';
import 'package:minda_sales/pages/complain_history_page.dart';
import 'package:minda_sales/pages/complain_page.dart';
import 'package:minda_sales/pages/employee_report_page.dart';
import 'package:minda_sales/pages/feedback_page.dart';
import 'package:minda_sales/pages/forget_password_page.dart';
import 'package:minda_sales/pages/homePage.dart';
import 'package:minda_sales/pages/login_otp_page.dart';
import 'package:minda_sales/pages/newsletter_page.dart';
import 'package:minda_sales/pages/order_details_page.dart';
import 'package:minda_sales/pages/order_history_page.dart';
import 'package:minda_sales/pages/product_page.dart';
import 'package:minda_sales/pages/profile_page.dart';
import 'package:minda_sales/pages/report_history_page.dart';
import '../pages/navigation_page.dart';
import '../pages/login_page.dart';


class AppRoutes {
  static const loginPage = '/login_page';
  static const homePage = '/home_page';
  static const navigationPage = '/navigationPage';
  static const productDetailPage = '/productDetailPage';
  static const splashScreenPage = '/splashScreenPage';
  static const forgetPasswordPage = '/forgetPasswordPage';
  static const loginOtpPage = '/loginOtpPage';
  static const orderHistoryPage = '/orderHistoryPage';
  static const orderDetailsPage = '/orderDetailsPage';
  static const cataloguePage = '/cataloguePage';
  static const newsletterPage = '/newsletterPage';
  static const feedbackPage = '/feedbackPage';
  static const complainHistoryPage = '/complainHistoryPage';
  static const complainPage = '/complainPage';
  static const employeeReportPage = '/employeeReportPage';
  static const reportHistoryPage = '/reportHistoryPage';
  static const profilePage = '/profilePage';


  static Map<String, Widget Function(BuildContext)> getRoutes(BuildContext _) {
    return <String, Widget Function(BuildContext)>{
      loginPage: (_) => const LoginPage(),
      homePage: (_) => const HomePage(),
      navigationPage: (_) => const NavigationPage(),
      productDetailPage: (_) => const ProductPage(),
      splashScreenPage: (_) => SplashScreen(),
      forgetPasswordPage: (_) => ForgetPasswordPage(),
      loginOtpPage: (_) => LoginOtpPage(),
      orderHistoryPage: (_) => OrderHistoryPage(),
      orderDetailsPage: (_) => OrderDetailsPage(),
      cataloguePage: (_) => CataloguePage(),
      newsletterPage: (_) => NewsletterPage(),
      feedbackPage: (_) => FeedbackPage(),
      complainHistoryPage: (_) => ComplainHistoryPage(),
      complainPage: (_) => ComplainPage(),
      employeeReportPage: (_) => EmployeeReportPage(),
      reportHistoryPage: (_) => ReportHistoryPage(),
      profilePage: (_) => const ProfilePage(),
    };
  }
}
