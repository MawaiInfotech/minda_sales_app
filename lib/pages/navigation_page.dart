import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    pageController = PageController(initialPage: pageIndex);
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
        appBar:const AppTopBar() ,
        drawer: _buildDrawer(),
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

  _buildDrawer(){
    return Drawer(
      child: ListView(
        padding: const EdgeInsets.all(0),
        children: [
           DrawerHeader(
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    colors: [
                      AppColors.blue,
                      AppColors.orangeShade300
                    ])
            ), //BoxDecoration
            child: Center(
              child: UserAccountsDrawerHeader(
                decoration: BoxDecoration(),
                accountName: Text(
                  "Pranav",
                  style: TextStyle(fontSize: 18),
                ),
                accountEmail: Text("pranav@mawaimail.com"),
                currentAccountPictureSize: Size.square(50),
                currentAccountPicture: Image.asset("assets/images/boy.png") //circleAvatar
              ),
            ), //UserAccountDrawerHeader
          ), //DrawerHeader
          ListTile(
            horizontalTitleGap: 0,
            leading: Image.asset("assets/images/home.png",scale: 25,),
            title: const Text(' Home '),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            horizontalTitleGap: 0,
            leading: Image.asset("assets/images/catalogue.png",scale: 25.dw,),
            title: const Text(' Catalogue '),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            horizontalTitleGap: 0,
            leading: Image.asset("assets/images/product.png",scale: 25.dw,),
            title: const Text(' Products '),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            horizontalTitleGap: 0,
            leading:Image.asset("assets/images/contact.png",scale: 25.dw,),
            title: const Text(' Contact Us '),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            horizontalTitleGap: 0,
            leading: Image.asset("assets/images/disclaimer.png",scale: 25.dw,),
            title: const Text(' Disclaimer '),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            horizontalTitleGap: 0,
            leading: Image.asset("assets/images/privacy_policy.png",scale: 25.dw,),
            title: const Text('Privacy Policy'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            horizontalTitleGap: 0,
            leading:Image.asset("assets/images/logout.png",scale: 25.dw,),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
