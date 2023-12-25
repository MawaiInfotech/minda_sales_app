import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:minda_sales/pages/loginPage.dart';
import 'package:minda_sales/pages/login_page1.dart';
import 'package:minda_sales/pages/login_page2.dart';
import 'package:minda_sales/pages/login_page3.dart';
import 'package:minda_sales/pages/login_page4.dart';
import 'package:minda_sales/pages/signup_page.dart';
import 'package:minda_sales/pages/signup_page1.dart';
import 'package:minda_sales/pages/signup_page2.dart';
import 'package:minda_sales/pages/signup_page4.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/themes/app_theme.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/screen_size_init.dart';

class MyApp extends StatelessWidget{
  const MyApp({Key? key}) : super(key:key);

  @override
  Widget build(BuildContext context){
    return ScreenSizeInit(
      designSize: const Size(414, 866),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme:  AppTheme.theme,
     //   initialRoute:  AppRoutes.signupPage2,
        routes: AppRoutes.getRoutes(context),
        home: AnimatedSplashScreen(
            duration: 500,
            animationDuration:const Duration(milliseconds: 1000),
            splash: 'assets/images/mindaIcon.png',
            nextScreen: const SignupPage(),
            splashIconSize: 2000.0,
            splashTransition: SplashTransition.scaleTransition,
            backgroundColor: Colors.white),
      ),
    );
  }
}