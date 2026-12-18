import 'dart:async';
import 'dart:io'; // Added for Platform check
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:lottie/lottie.dart';
import 'package:minda_sales/pages/login_page.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/themes/app_theme.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/drawer_screen.dart';
import 'package:minda_sales/widgets/screen_size_init.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();


class MyApp extends StatefulWidget{
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    if (Platform.isAndroid) {
      InAppUpdate.checkForUpdate().then((updateInfo) {
        if (updateInfo.updateAvailability ==
            UpdateAvailability.updateAvailable) {
          if (updateInfo.immediateUpdateAllowed) {
            InAppUpdate.performImmediateUpdate();
          } else if (updateInfo.flexibleUpdateAllowed) {
            InAppUpdate.startFlexibleUpdate().then((result) {
              if (result == AppUpdateResult.success) {
                InAppUpdate.completeFlexibleUpdate();
              }
            });
          }
        }
      }).catchError((e) {
        FirebaseCrashlytics.instance.log(
          'In-app update check failed: $e',
        );
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    FirebaseCrashlytics.instance.log(
      'Minda Sales lifecycle state: ${state.name}',
    );

    FirebaseCrashlytics.instance.setCustomKey(
      'last_app_lifecycle_state',
      state.name,
    );
  }
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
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
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer(const Duration(seconds: 5), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => token.isEmpty
              ? const LoginPage()
              : const DrawerScreen(true),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

// Keep your existing build method.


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
