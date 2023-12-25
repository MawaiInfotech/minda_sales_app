import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:minda_sales/pages/login_page4.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/themes/app_theme.dart';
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
       // initialRoute:  AppRoutes.loginPage4,
        routes: AppRoutes.getRoutes(context),
        home: AnimatedSplashScreen(
            duration: 2000,
            animationDuration:Duration(milliseconds: 1000),
            splash: 'assets/images/mindaIcon.png',
            nextScreen: LoginPage4(),
            splashTransition: SplashTransition.rotationTransition,
            backgroundColor: Colors.white),
      ),
    );
  }
}