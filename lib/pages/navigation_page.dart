import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:minda_sales/bloc/homepage_bloc.dart';
import 'package:minda_sales/pages/cart_page.dart';
import 'package:minda_sales/pages/login_page.dart';
import 'package:minda_sales/pages/order_details_page.dart';
import 'package:minda_sales/pages/order_history_page.dart';
import 'package:minda_sales/pages/outstanding_page.dart';
import 'package:minda_sales/pages/product_category_page.dart';
import 'package:minda_sales/pages/wishlist_page.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/pages/homePage.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../routes/app_routes.dart';
import '../services/homepage_service.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({Key? key}) : super(key: key);

  @override
  _NavigationPageState createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int pageIndex = 0;
  late PageController pageController;

  var Items = [
    Image.asset(
      'assets/images/house.png',
      scale: 14.dw,
    ),
    Image.asset(
      'assets/images/order.png',
      scale: 14.dw,
    ),
    Image.asset(
      'assets/images/order_history.png',
      scale: 18.dw,
    ),
    Image.asset(
      'assets/images/outstanding.png',
      scale: 16.dw,
    ),
    Image.asset(
      'assets/images/wishlist.png',
      scale: 18.dw,
    ),
    Image.asset(
      'assets/images/cart.png',
      scale: 14.dw,
    ),
  ];

  List<Widget> tabPages = [
    const HomePage(),
    const ProductCategoryPage(),
    const OrderHistoryPage(),
    const OutstandingPage(),
    const WishlistPage(),
    const CartPage(),
  ];

  late HomePageBloc homePageBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    pageController = PageController(initialPage: pageIndex);
    final homePageService = Provider.of<HomePageService>(context, listen: false);
    homePageBloc = HomePageBloc(homePageService);
    homePageBloc.init();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    pageController.dispose();
    super.dispose();
  }

  void onPageChanged(int page) {
    setState(() {
      pageIndex = page;
    });
  }

  void onTabTapped(int index) {
    pageController.jumpToPage(index);
    pageController.animateToPage(index,
        duration: const Duration(milliseconds: 500), curve: Curves.linear);
  }

  final double xOffset = 230;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return showExitPopup();
      },
      child: Scaffold(
        backgroundColor: Colors.grey.shade200,
        appBar:AppBar(
          backgroundColor: AppColors.lightGrey,
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(color: AppColors.black),
          centerTitle: true,
          elevation: 0.dw,
          toolbarHeight: 80.dw,
          title: Image.asset(
            "assets/images/mindaIcon.png",
            scale: 6.dw,
          ),
          leading: IconButton(
              onPressed: () {
                if (ZoomDrawer.of(context)!.isOpen()) {
                  ZoomDrawer.of(context)!.close();
                } else {
                  ZoomDrawer.of(context)!.open();
                }
              },
              icon: const Icon(Icons.menu)),
          actions: [
            InkWell(
              onTap: (){
                Navigator.pushNamed(context, AppRoutes.checkInCheckoutPage);
              },
                child: Image.asset("assets/images/location.png",scale: 18.dw,))
          ],
        ),


        bottomNavigationBar: Container(
          //height: 90,
          color: AppColors.white,
          child: CurvedNavigationBar(
            backgroundColor: Colors.transparent,
            items: Items,
            index: pageIndex,
            onTap: onTabTapped,
          ),
        ),
        body: PageView(
          onPageChanged: onPageChanged,
          controller: pageController,
          children: tabPages,
        ),
      ),
    );
  }

  Future<bool> showExitPopup() async {
    return await showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Confirm"),
            content: const Text("Do you want to exit the App"),
            actions: [
              ElevatedButton(
                  onPressed: () {

                    Navigator.of(context).pop();
                  },
                  child: const Text("No")),
              ElevatedButton(
                  onPressed: () {
                    //exit(0);
                    // SystemNavigator.pop();
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (BuildContext context) =>
                            const LoginPage()),
                            (route) => false);

                    //Navigator.of(context).pop(true);
                  },
                  child: const Text("Yes"))
            ],
          );
        }) ??
        false;
  }


}
