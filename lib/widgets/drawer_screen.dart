import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:minda_sales/pages/navigation_page.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../routes/app_routes.dart';
import '../themes/app_colors.dart';
import 'menu_screen.dart';

class DrawerScreen extends StatefulWidget {
   DrawerScreen(this.isLogin, {super.key});

  bool isLogin;

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {

  final  zoomDrawerController = ZoomDrawerController();




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ZoomDrawer(
        controller: zoomDrawerController,
        style: DrawerStyle.defaultStyle,
        menuScreen: const MenuScreen(),
        mainScreen:  NavigationPage(widget.isLogin),
        borderRadius: 40.0.dw,
        menuBackgroundColor: Colors.orange.shade50,
        showShadow: true,
        angle: 0,
        slideWidth: 280.dw,
        openCurve: Curves.easeIn,
        closeCurve: Curves.easeInOut,
      ),
    );
  }

}



