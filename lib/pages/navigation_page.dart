import 'package:carousel_slider/carousel_slider.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:minda_sales/bloc/decrease_badge_count_bloc.dart';
import 'package:minda_sales/bloc/homepage_bloc.dart';
import 'package:minda_sales/bloc/logout_bloc.dart';
import 'package:minda_sales/bloc/pending_qty_count_bloc.dart';
import 'package:minda_sales/bloc/popup_bloc.dart';
import 'package:minda_sales/model/popup_model.dart';
import 'package:minda_sales/pages/cart_page.dart';
import 'package:minda_sales/pages/login_page.dart';
import 'package:minda_sales/pages/order_history_page.dart';
import 'package:minda_sales/pages/pending_order_page.dart';
import 'package:minda_sales/pages/popup_details_page.dart';
import 'package:minda_sales/pages/product_category_page.dart';
import 'package:minda_sales/pages/wishlist_page.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/popup_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/pages/homePage.dart';
import 'package:provider/provider.dart';
import 'package:badges/badges.dart' as badges;

import '../model/cart_count_model.dart';
import '../prefbox.dart';
import '../routes/app_routes.dart';
import '../services/homepage_service.dart';
import '../state/cart_count_state.dart';

class NavigationPage extends StatefulWidget {
   const NavigationPage(this.isLogin,{Key? key}) : super(key: key);

 final bool isLogin;

  @override
  _NavigationPageState createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int pageIndex = 0;
  late PageController pageController;

  final CarouselSliderController carouselController = CarouselSliderController();

  int currentIndex = 0;

  List<Widget> tabPages = [
    const HomePage(),
    const ProductCategoryPage(),
    const OrderHistoryPage(),
    const PendingOrderPage(),
    const WishlistPage(),
    const CartPage(1),
  ];

  late String currentTitle;

  late HomePageBloc homePageBloc;

  late PopUpBloc popUpBloc;

  late LogoutBloc logoutBloc;

  late OrderService orderService;

  late PendingQtyCountBloc pendingQtyCountBloc;

  late DecreaseBadgeCountBloc decreaseBadgeCountBloc;


  void _setAppBarContent() {
    switch(pageIndex) {
      case 0:
          currentTitle = userName;
        break;
      case 1:
          currentTitle = "Products Category";
        break;
      case 2:
          currentTitle = "Order History";
        break;
      case 3:
          currentTitle = "Pending Order";
        break;
      case 4:
          currentTitle = "Wishlist";
        break;
      case 5:
          currentTitle = "Cart";
        break;
      default:
        break;
    }
  }


  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: pageIndex);
    final homePageService = Provider.of<HomePageService>(context, listen: false);
    final loginService = Provider.of<LoginService>(context, listen: false);
    orderService = Provider.of<OrderService>(context,listen: false);
    homePageBloc = HomePageBloc(homePageService);
    homePageBloc.stream.listen((state) async {
      state.whenOrNull(
        content: (model) async {
          print("User Status: ${model.userStatus}");

          if (model.userStatus == "N") {
            await _applyLogout();
          }
        },
      );
    });
    homePageBloc.init();

    popUpBloc = PopUpBloc(homePageService);
    popUpBloc.init();
    logoutBloc = LogoutBloc(loginService);
    pendingQtyCountBloc = PendingQtyCountBloc(orderService);
    pendingQtyCountBloc.init();
    widget.isLogin ? _showDialog() : null;
    _setAppBarContent();
    decreaseBadgeCountBloc = DecreaseBadgeCountBloc(homePageService);
    decreaseBadgeCountBloc.init();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void onPageChanged(int page) {
    setState(() {
      pageIndex = page;
    });
    _setAppBarContent();
  }

  void onTabTapped(int index) {
    pageController.jumpToPage(index);
    pageController.animateToPage(index, duration: const Duration(milliseconds: 500), curve: Curves.linear);
    _setAppBarContent();
  }

  final double xOffset = 230;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if(pageIndex == 0){
          return showExitPopup();
        }else{
          setState(() {
            pageIndex = 0;
          });
          pageController.jumpTo(0);
          return false;
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.grey.shade200,
        appBar:AppBar(
          backgroundColor: AppColors.red,
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(color: AppColors.white),
          elevation: 0.dw,
          toolbarHeight: 60.dw,
          title: Text(currentTitle,style: TextStyle(fontSize: 18.dw),),
          leading: IconButton(
              onPressed: () {
                if (ZoomDrawer.of(context)!.isOpen()) {
                  ZoomDrawer.of(context)!.close();
                } else {
                  ZoomDrawer.of(context)!.open();
                }
              },
              icon: const Icon(Icons.menu),
          ),
          actions: [
            userType == "E" ?
            InkWell(
              onTap: (){
                Navigator.pushNamed(context, AppRoutes.dayTrackerPage);
              },
                child: Image.asset("assets/images/location.png",scale: 20.dw,),
            )
                : const SizedBox()
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: CurvedNavigationBar(
            backgroundColor: Colors.transparent,
            items: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset(
                    'assets/images/house.png',
                    scale: 17.dw,
                  ),
                  Text("Home",style: TextStyle(fontSize: 11.dw),textAlign: TextAlign.center,)
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset(
                    'assets/images/order.png',
                    scale: 16.dw,
                  ),
                  Text("Products",style: TextStyle(fontSize: 11.dw),textAlign: TextAlign.center,)
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset(
                    'assets/images/order_history.png',
                    scale: 20.dw,
                  ),
                  Text("Order History",style: TextStyle(fontSize: 11.dw),textAlign: TextAlign.center,)
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  badges.Badge(
                    badgeContent: _buildCountBody(),
                    child: Image.asset(
                      'assets/images/pending_order.png',
                      scale: 20.dw,
                    ),
                  ),
                  Text("Pending Order",style: TextStyle(fontSize: 11.dw),textAlign: TextAlign.center,)
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset(
                    'assets/images/wishlist.png',
                    scale: 16.dw,
                  ),
                  Text("Wishlist",style: TextStyle(fontSize: 11.dw),textAlign: TextAlign.center,)
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset(
                    'assets/images/cart.png',
                    scale: 16.dw,
                  ),
                  Text("Cart",style: TextStyle(fontSize: 11.dw),textAlign: TextAlign.center,)
                ],
              ),
            ],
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
            content: const Text("Do you want to exit the App ?"),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 40.dw),
                      backgroundColor: AppColors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.dw),
                      )
                    ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text("No"),
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 40.dw),
                          backgroundColor: AppColors.green,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5.dw)
                          ),
                      ),
                      onPressed: () {
                        //exit(0);
                        // SystemNavigator.pop();
                       _applyLogout();
                      },
                      child: const Text("Yes")),
                ],
              )
            ],
          );
        }) ??
        false;
  }

  Future<void> _applyLogout() async {
    await logoutBloc.init();
    final state= logoutBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: AppColors.white),)));
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (BuildContext context) =>
                  const LoginPage()),
                  (route) => false
          );
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }

  Future<void> _showDialog() async{
    await Future.delayed(const Duration(milliseconds: 50));
    return showDialog(
      context: context,
      builder: (ctx) => _buildDialogBody(),
    );
  }

  _buildDialogBody(){
    return BlocConsumer<PopUpBloc, PopUpState>(
      bloc: popUpBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildDialogLoading,
            content: _buildDialogContent,
            success: _buildDialogContent,
            failed: (form, __) => _buildDialogContent(form));
      },
    );
  }

  Widget _buildDialogLoading(List<PopUpModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildDialogContent(List<PopUpModel> model) {
    return AlertDialog(
      titlePadding:  EdgeInsets.all(0.dw),
      contentPadding: EdgeInsets.all(0.dw),
      insetPadding: EdgeInsets.all(20.dw),
      title: Container(alignment: Alignment.topRight,
        child: IconButton(onPressed:(){
          Navigator.pop(context);
        }, icon: const Icon(Icons.close)),),
      content:SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset("assets/images/mindaIcon.png",scale: 6,),
            SizedBox(height: 20.dh,),
            _buildCarouselSlider(model)
          ],
        ),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
                onPressed: (){
                  carouselController.previousPage();
                },
                style: ElevatedButton.styleFrom(
                  shape:const CircleBorder(),
                  backgroundColor: AppColors.black.withOpacity(0.2),
                ),
                child: const Icon(Icons.arrow_back_ios_new_outlined),),
            ElevatedButton(
                onPressed: (){
                  carouselController.nextPage();
                },
                style: ElevatedButton.styleFrom(
                  shape:const CircleBorder(),
                  backgroundColor: AppColors.black.withOpacity(0.2),
                ),
                child: const Icon(Icons.arrow_forward_ios))
          ],
        )
      ],
    );
  }

  _buildCarouselSlider(List<PopUpModel> model) {
    return Expanded(
      child: CarouselSlider.builder(
        carouselController: carouselController,
        options: CarouselOptions(
            autoPlay: false,
            scrollPhysics: const BouncingScrollPhysics(),
            aspectRatio: 5/8,
            viewportFraction: 1,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              },
              );
            }),
        itemCount: model.length,
        itemBuilder: (BuildContext context, int index, int realIndex) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.all(2.0.dw),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox(
                    height: 490.dh,
                    child: Image.network(
                      model[index].imagePath,
                      fit: BoxFit.fill,
                      width: double.infinity,
                    ),
                  ),
                ),
              ),
              ElevatedButton(
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>  PopupDetailsPage(partNo: model[index].partNo,custCode :"")),);
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.dw),
                      )
                  ),
                  child:  const Text("View Details")
              )
            ],
          );
        },
      ),
    );
  }

  _buildCountBody(){
    return BlocConsumer<PendingQtyCountBloc, CartCountState>(
      bloc: pendingQtyCountBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildCartCountLoading,
            content: _buildCartCountContent,
            success: _buildCartCountContent,
            failed: (form, __) => _buildCartCountContent(form)
        );
      },
    );
  }

  Widget _buildCartCountLoading(CartCountModel model) {
    return Text(model.data.toString(),style: TextStyle(color: AppColors.white,fontSize: 12.dw),);
  }

  Widget _buildCartCountContent(CartCountModel model) {
    return Text(model.data.toString(),style: TextStyle(color: AppColors.white,fontSize: 12.dw),);
  }


}
