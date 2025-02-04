import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:minda_sales/pages/login_page.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/services/firebasenotification_service.dart';
import 'package:minda_sales/themes/app_theme.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/drawer_screen.dart';
import 'package:minda_sales/widgets/screen_size_init.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();


class MyApp extends StatelessWidget{
  MyApp({Key? key}) : super(key:key);

  @override
  Widget build(BuildContext context){
    return ScreenSizeInit(
      designSize: const Size(414, 866),
      child: MaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        theme:  AppTheme.theme,
        routes: AppRoutes.getRoutes(context),
        initialRoute:  AppRoutes.splashScreenPage,
        //home: SplashScreen(),
      ),
    );
  }
}



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5),
            ()=>Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => token.isEmpty ? const LoginPage() : const DrawerScreen(true)))
    );
  }


  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset("assets/images/Minda_App_cover_page.jpg",fit: BoxFit.fill,),
        Positioned(
          height: 550.dh,
          left: 100.dw,
          right: 80.dw,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              "assets/images/E MITRA LOGO.png",
              alignment: Alignment.topCenter,
              scale: 14.dw,
            ),
          ),
        ),
        Positioned(
          height: 900.dh,
          left: 80.dw,
          right: 80.dw,
          child: Align(
              alignment: Alignment.bottomCenter,
              child: Lottie.asset("assets/lottie/loading.json",alignment: Alignment.bottomCenter)),
        )
      ],
    );
  }
}