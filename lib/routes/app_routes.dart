import 'package:flutter/cupertino.dart';
import 'package:minda_sales/app.dart';
import 'package:minda_sales/pages/add_market_page.dart';
import 'package:minda_sales/pages/catalogue_page.dart';
import 'package:minda_sales/pages/checkin_checkout_page.dart';
import 'package:minda_sales/pages/complain_history_page.dart';
import 'package:minda_sales/pages/complain_page.dart';
import 'package:minda_sales/pages/contactus_page.dart';
import 'package:minda_sales/pages/disclaimer_page.dart';
import 'package:minda_sales/pages/edit_order_page.dart';
import 'package:minda_sales/pages/emp_route_details_page.dart';
import 'package:minda_sales/pages/employee_report_page.dart';
import 'package:minda_sales/pages/event_page.dart';
import 'package:minda_sales/pages/feedback_page.dart';
import 'package:minda_sales/pages/forget_password_page.dart';
import 'package:minda_sales/pages/holidays_page.dart';
import 'package:minda_sales/pages/homePage.dart';
import 'package:minda_sales/pages/location_detail_page.dart';
import 'package:minda_sales/pages/login_otp_page.dart';
import 'package:minda_sales/pages/minda_network_page.dart';
import 'package:minda_sales/pages/new_enrollment_page.dart';
import 'package:minda_sales/pages/newsletter_page.dart';
import 'package:minda_sales/pages/order_details_page.dart';
import 'package:minda_sales/pages/order_history_page.dart';
import 'package:minda_sales/pages/popup_details_page.dart';
import 'package:minda_sales/pages/privacy_policy_page.dart';
import 'package:minda_sales/pages/product_page.dart';
import 'package:minda_sales/pages/profile_page.dart';
import 'package:minda_sales/pages/report_history_page.dart';
import 'package:minda_sales/pages/route_details.dart';
import 'package:minda_sales/pages/sign_up_page.dart';
import 'package:minda_sales/pages/video_play_page.dart';
import 'package:minda_sales/pages/wishlist_page.dart';
import 'package:minda_sales/widgets/drawer_screen.dart';
import '../pages/navigation_page.dart';
import '../pages/login_page.dart';


class AppRoutes {
  static const loginPage = '/login_page';
  static const signUpPage = '/signUpPage';
  static const homePage = '/home_page';
 // static const navigationPage = '/navigationPage';
  static const splashScreenPage = '/splashScreenPage';
  static const forgetPasswordPage = '/forgetPasswordPage';
  static const loginOtpPage = '/loginOtpPage';
  static const orderHistoryPage = '/orderHistoryPage';
  static const cataloguePage = '/cataloguePage';
  static const newsletterPage = '/newsletterPage';
  static const feedbackPage = '/feedbackPage';
  static const complainHistoryPage = '/complainHistoryPage';
  static const complainPage = '/complainPage';
  static const employeeReportPage = '/employeeReportPage';
  static const reportHistoryPage = '/reportHistoryPage';
  static const profilePage = '/profilePage';
  static const contactUsScreen = '/contactUsScreen';
  static const disclaimerPage = '/disclaimerPage';
  static const privacyPolicyPage = '/privacyPolicyPage';
  static const checkInCheckoutPage = '/checkInCheckoutPage';
  static const locationDetailPage = '/locationDetailpage';
  static const holidayPage = '/holidayPage';
  static const addMarketPage = '/addMarketPage';
  static const newEnrollmentPage = '/newEnrollmentPage';
  static const mindaNetworkPage = '/mindaNetworkPage';
  static const wishlistPage = '/wishlistPage';
  static const eventPage = '/eventPage';
  static const routeDetailsPage = '/routeDetailsPage';
  static const empRouteDetailsPage = '/empRouteDetailsPage';

  static Map<String, Widget Function(BuildContext)> getRoutes(BuildContext _) {
    return <String, Widget Function(BuildContext)>{
      loginPage: (_) => const LoginPage(),
      signUpPage: (_) => const SignUpPage(),
      homePage: (_) => const HomePage(),
      splashScreenPage: (_) => const SplashScreen(),
      forgetPasswordPage: (_) => const ForgetPasswordPage(),
      loginOtpPage: (_) => const LoginOtpPage(),
      orderHistoryPage: (_) => const OrderHistoryPage(),
      cataloguePage: (_) => const CataloguePage(),
      newsletterPage: (_) => const NewsletterPage(),
      feedbackPage: (_) => const FeedbackPage(),
      complainHistoryPage: (_) => const ComplainHistoryPage(),
      complainPage: (_) => const ComplainPage(),
      employeeReportPage: (_) => const EmployeeReportPage(),
      reportHistoryPage: (_) => const ReportHistoryPage(),
      profilePage: (_) => const ProfilePage(),
      contactUsScreen: (_) => const ContactUsPage(),
      disclaimerPage: (_) => const DisclaimerPage(),
      privacyPolicyPage: (_) => const PrivacyPolicyPage(),
      checkInCheckoutPage: (_) => const CheckInCheckOutPage(),
      locationDetailPage: (_) => const LocationDetailsPage(),
      holidayPage: (_) => const HolidayPage(),
      addMarketPage: (_) => const AddMarketPage(),
      newEnrollmentPage: (_) => const NewEnrollmentPage(),
      mindaNetworkPage: (_) => const MindaNetworkPage(),
      wishlistPage: (_) => const WishlistPage(),
      eventPage: (_) => const EventPage(),
      routeDetailsPage: (_) => const RouteDetailsPage(),
      empRouteDetailsPage: (_) => const EmpRouteDetailsPage(),
    };
  }
}
