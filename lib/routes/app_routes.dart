import 'package:flutter/cupertino.dart';
import 'package:minda_sales/app.dart';
import 'package:minda_sales/pages/add_market_page.dart';
import 'package:minda_sales/pages/aging_page.dart';
import 'package:minda_sales/pages/catalogue_page.dart';
import 'package:minda_sales/pages/checkin_checkout_page.dart';
import 'package:minda_sales/pages/complain_history_page.dart';
import 'package:minda_sales/pages/complain_page.dart';
import 'package:minda_sales/pages/contactus_page.dart';
import 'package:minda_sales/pages/daily_activity_page.dart';
import 'package:minda_sales/pages/day_tracker_screen.dart';
import 'package:minda_sales/pages/delete_account.dart';
import 'package:minda_sales/pages/disclaimer_page.dart';
import 'package:minda_sales/pages/emp_route_details_page.dart';
import 'package:minda_sales/pages/event_page.dart';
import 'package:minda_sales/pages/expo_register_page.dart';
import 'package:minda_sales/pages/feedback_page.dart';
import 'package:minda_sales/pages/forget_password_page.dart';
import 'package:minda_sales/pages/holidays_page.dart';
import 'package:minda_sales/pages/homePage.dart';
import 'package:minda_sales/pages/ledger_page.dart';
import 'package:minda_sales/pages/location_detail_page.dart';
import 'package:minda_sales/pages/login_otp_page.dart';
import 'package:minda_sales/pages/minda_network_page.dart';
import 'package:minda_sales/pages/new_enrollment_page.dart';
import 'package:minda_sales/pages/newsletter_page.dart';
import 'package:minda_sales/pages/order_history_page.dart';
import 'package:minda_sales/pages/outstanding_page.dart';
import 'package:minda_sales/pages/privacy_policy_page.dart';
import 'package:minda_sales/pages/profile_page.dart';
import 'package:minda_sales/pages/report_history_page.dart';
import 'package:minda_sales/pages/route_details.dart';
import 'package:minda_sales/pages/scheme_page.dart';
import 'package:minda_sales/pages/service_report_screen.dart';
import 'package:minda_sales/pages/sign_up_page.dart';
import 'package:minda_sales/pages/wishlist_page.dart';
import '../pages/all_device_screen.dart';
import '../pages/login_page.dart';
import '../pages/service_report_list_screen.dart';


class AppRoutes {
  static const loginPage = '/login_page';
  static const signUpPage = '/signUpPage';
  static const homePage = '/home_page';
  static const splashScreenPage = '/splashScreenPage';
  static const forgetPasswordPage = '/forgetPasswordPage';
  static const loginOtpPage = '/loginOtpPage';
  static const orderHistoryPage = '/orderHistoryPage';
  static const cataloguePage = '/cataloguePage';
  static const newsletterPage = '/newsletterPage';
  static const feedbackPage = '/feedbackPage';
  static const complainHistoryPage = '/complainHistoryPage';
  static const complainPage = '/complainPage';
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
  static const deleteAccount = '/deleteAccount';
  static const couponDetailsPage = '/couponDetailsPage';
  static const scanCouponPage = '/scanCouponPage';
  static const autoRegistrationPage = '/autoRegistrationPage';
  static const schemePage = '/schemePage';
  static const ledgerPage = '/ledgerPage';
  static const outstandingPage = '/outstandingPage';
  static const agingPage = '/agingPage';
  static const dayTrackerPage = '/dayTrackerPage';
  static const dailyActivityPage = '/dailyActivityPage';
  static const serviceReportScreen = '/serviceReportScreen';
  static const serviceReportListScreen = '/serviceReportListScreen';
  static const allDeviceScreen = '/allDeviceScreen';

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
      deleteAccount: (_) => const DeleteAccountPage(),
      autoRegistrationPage: (_) => const ExpoRegisterPage(),
      schemePage: (_) => const SchemePage(),
      ledgerPage: (_) => const LedgerPage(),
      outstandingPage: (_) => const OutstandingPage(),
      agingPage: (_) => const AgingPage(),
      dayTrackerPage: (_) =>  DayTrackerScreen(),
      dailyActivityPage: (_) =>  DailyActivityPage(),
      serviceReportScreen: (_) =>  ServiceReportScreen(),
      serviceReportListScreen: (_) =>  ServiceReportListScreen(),
      allDeviceScreen: (_) =>  AllDeviceScreen(),
    };
  }
}
