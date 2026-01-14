import 'dart:async';
import 'dart:io'; // Added for Platform check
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


class MyApp extends StatefulWidget{
  MyApp({Key? key}) : super(key:key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState(){
    super.initState();

    // if (Platform.isAndroid) {
    //   InAppUpdate.checkForUpdate().then((updateInfo) {
    //     if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable) {
    //       if (updateInfo.immediateUpdateAllowed) {
    //         // Perform immediate update
    //         InAppUpdate.performImmediateUpdate().then((appUpdateResult) {
    //           if (appUpdateResult == AppUpdateResult.success) {
    //             // App Update successful
    //           }
    //         });
    //       } else if (updateInfo.flexibleUpdateAllowed) {
    //         // Perform flexible update
    //         InAppUpdate.startFlexibleUpdate().then((appUpdateResult) {
    //           if (appUpdateResult == AppUpdateResult.success) {
    //             // App Update successful
    //             InAppUpdate.completeFlexibleUpdate();
    //           }
    //         });
    //       }
    //     }
    //   }).catchError((e) {
    //     print('InAppUpdate check failed: $e');
    //   });
    // } else {
    //   print('InAppUpdate not supported on this platform');
    // }
  }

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
        Image.asset("assets/images/app_cover.jpg",fit: BoxFit.fill,),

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
