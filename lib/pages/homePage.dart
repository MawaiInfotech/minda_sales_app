import 'package:flutter/material.dart' ;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/homepage_bloc.dart';
import 'package:minda_sales/bloc/outstanding_bloc.dart';
import 'package:minda_sales/model/banner_model.dart';
import 'package:minda_sales/model/dashboard_model.dart';
import 'package:minda_sales/model/home_data_model.dart';
import 'package:minda_sales/model/outstanding_model.dart';
import 'package:minda_sales/model/video_banner_model.dart';
import 'package:minda_sales/pages/popup_details_page.dart';
import 'package:minda_sales/pages/product_page.dart';
import 'package:minda_sales/pages/video_play_page.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/homepage_state.dart';
import 'package:minda_sales/state/outstanding_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../bloc/aging_bloc.dart';
import '../model/aging_model.dart';
import '../routes/app_routes.dart';
import '../state/aging_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final CarouselSliderController carouselController = CarouselSliderController();

  int currentIndex = 0;

  late HomePageBloc homePageBloc;

  late HomePageService homePageService;

  late OutstandingBloc outstandingBloc;

  late AgingBloc agingBloc;



  @override
  void initState() {
    super.initState();
    homePageService = Provider.of<HomePageService>(context, listen: false);
    homePageBloc = HomePageBloc(homePageService);
    homePageBloc.init();
    outstandingBloc = OutstandingBloc(homePageService,);
    outstandingBloc.init();
    agingBloc =AgingBloc(homePageService);
    agingBloc.init();
    (checkExpo == "Y" && userType != "E")  ?_buildAutoExpoDialogue() : Container();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.lightGrey,
        body: _buildBody()
    );
  }

  _buildBody(){
    return BlocConsumer<HomePageBloc, HomepageState>(
      bloc: homePageBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildLoading,
            content: _buildContent,
            success: _buildContent,
            failed: (form, __) => _buildContent(form)
        );
      },
    );
  }

  Widget _buildLoading(DashboardModel dashboardModel){
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(DashboardModel dashboardModel){
    return Column(
      children: [
        _buildSearchButton(),
        _buildBanner(dashboardModel.banner_data),
        _buildTiles(dashboardModel.data),
        _buildElevatedButton(),
        SizedBox(height: 10.dh,),
        _buildBottomImage(dashboardModel.videobanner),
        SizedBox(height: 20.dh,)
      ],
    );
  }

  _buildSearchButton(){
    return Container(
      height: 50.dh,
      width: double.infinity,
      color: AppColors.red,
      padding: EdgeInsets.symmetric(horizontal: 20.dw,vertical: 5.dh),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.white
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>  ProductPage(
                  "ALL",
                  "ALL",
                  "Home", // set dummy text
                userType
              ),
            ),
          );
        },
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text("Search Product",style: TextStyle(
            color: AppColors.grey.shade700
          ),),
        ),
      ),
    );
  }

  _buildBanner(List<BannerModel> banner) {
    return Expanded(
      child: CarouselSlider.builder(
        carouselController: carouselController,
        options: CarouselOptions(
            autoPlay: true,
            scrollPhysics: const BouncingScrollPhysics(),
            aspectRatio: 13/5,
            viewportFraction: 1,
            autoPlayInterval: const Duration(seconds: 5),
            onPageChanged: (index, reason) {
                  setState(() {
                    currentIndex = index;
                  });
            }),
        itemCount: banner.length,
        itemBuilder: (BuildContext context, int index, int realIndex) {
          return InkWell(
            onTap: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) =>  PopupDetailsPage(partNo: banner[index].part_no)),
              );
            },
            child: Container(
              margin: EdgeInsets.all(10.dw),
              decoration:BoxDecoration(
                  borderRadius: BorderRadius.circular(10.dw),
                  color: AppColors.red
                  ),
              child: Card(
                margin: EdgeInsets.all(1.5.dw),
                elevation: 2.dw,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.dw)),
                child: Padding(
                  padding: EdgeInsets.all(5.0.dw),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10.dw),
                    child: Image.network(
                      banner[index].imagePath,
                      scale: 5.dw,
                      fit: BoxFit.fill,
                      width: double.infinity,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  _buildTiles(List<HomeDataModel> homeDataModel) {
    return Container(
      height: 170.dh,
      alignment: Alignment.center,
      padding:  EdgeInsets.all(10.0.dw),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemCount: homeDataModel.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (BuildContext context, int index){
            return InkWell(
              onTap: (){
                if(homeDataModel[index].file_id == "MAS0000000015"){
                  Navigator.pushNamed(context, AppRoutes.cataloguePage);
                }
                if(homeDataModel[index].file_id == "MAS0000000016"){
                  Navigator.pushNamed(context, AppRoutes.newsletterPage);
                }
                if(homeDataModel[index].file_id == "MAS0000000026"){
                  Navigator.pushNamed(context, AppRoutes.wishlistPage);
                }
                if(homeDataModel[index].file_id == "MAS0000000018"){
                  Navigator.pushNamed(context, AppRoutes.schemePage);
                }
                if(homeDataModel[index].file_id == "MAS0000000022"){
                  Navigator.pushNamed(context, AppRoutes.profilePage);
                }
                if(homeDataModel[index].file_id == "MAS0000000033"){
                  Navigator.pushNamed(context, AppRoutes.complainHistoryPage);
                }
                if(homeDataModel[index].file_id == "MAS0000000038"){
                  Navigator.pushNamed(context, AppRoutes.eventPage);
                }
                if(homeDataModel[index].file_id == "MAS0000000030")
                {
                  _buildOutstandingDialog();
                }
                if(homeDataModel[index].file_id == "MAS0000000031")
                {
                  _buildAgingDialog();
                }
                if(homeDataModel[index].file_id == "MAS0000000041")
                {
                  Navigator.pushNamed(context, AppRoutes.couponDetailsPage);
                }
                if(homeDataModel[index].file_id == "MAS0000000040")
                {
                  Navigator.pushNamed(context, AppRoutes.scanCouponPage);
                }
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildTileImageContainer(homeDataModel, index),
                  _buildTileName(homeDataModel, index),
                ],
              ),
            );
          }),
    );

  }

  _buildTileImageContainer(List<HomeDataModel> homeDataModel, int index){
    return Container(
      decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          color: AppColors.red
      ),
      child: Card(
        margin: EdgeInsets.all(1.dw),
        color: AppColors.white,
        elevation: 5.dw,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.dw),),
        child: Padding(
            padding: EdgeInsets.all(10.dw),
            child: homeDataModel[index].iconImage.isNotEmpty ? Image.network(
              homeDataModel[index].iconImage,
              fit: BoxFit.cover,
              scale: 16.dw,
            ) : Image.asset("assets/images/catalogue.png",scale: 16,),
        ),
      ),
    );
  }

  _buildTileName(List<HomeDataModel> homeDataModel, int index){
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.0.dw,horizontal: 5.dw),
      width: 77.dw,
      child: Text(
        (homeDataModel[index].file_id == "MAS0000000041" || homeDataModel[index].file_id == "MAS0000000040") ? "${homeDataModel[index].fileName}\n" :homeDataModel[index].fileName,
        maxLines: 2,
        textAlign: TextAlign.center,
        style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.black,
            fontSize: 10.dw
        ),
      ),
    );
  }
  
  _buildElevatedButton(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal:20.dw),
      height: 50.dh,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.red,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5.dw)
          )
        ),
          onPressed: (){
            Navigator.pushNamed(context, AppRoutes.mindaNetworkPage);
          },
          child: const Center(child: Text("Minda Silca Network"))),
    );
  }

  _buildBottomImage(List<VideoBannerModel> banner){
    return Expanded(
      child: CarouselSlider.builder(
        carouselController: carouselController,
        options: CarouselOptions(
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 6),
            autoPlayCurve: Curves.easeInOutQuart,
            scrollPhysics: const BouncingScrollPhysics(),
            aspectRatio: 2,
            viewportFraction: 0.9,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            }),
        itemCount: banner.length,
        itemBuilder: (BuildContext context, int index, int realIndex) {
          return InkWell(
            onTap: () async {
              if(banner[index].video_path.isNotEmpty) {
                Navigator.push(context, MaterialPageRoute(builder: (context) =>  VideoPlayPage(banner[index].video_path)),);
              }
              else{
                final url = banner[index].link;
                if (await canLaunchUrl(Uri.parse(url))) {
                    await launch(url);
              } else
              {
              throw 'Could not launch : $url';
              }
              }
            },
            child: Card(
              elevation: 2.dw,
              child: Padding(
                padding: EdgeInsets.all(5.0.dw),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.dw),
                  child: FadeInImage(
                    image: NetworkImage(banner[index].image_path, scale: 5.dw,),
                    fit: BoxFit.fill,
                    width: double.infinity,
                    placeholder: NetworkImage(banner[index].image_path,),
                    imageErrorBuilder: (context, error, stackTrace) {
                      return Image.asset("assets/images/error.jpg", fit: BoxFit.fill,);
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  _buildOutstandingDialog() async{
    await Future.delayed(const Duration(milliseconds: 50));
    return showDialog(
      context: context,
      builder: (ctx) => _buildDialogBody(),
    );
  }

  _buildDialogBody(){
    return BlocConsumer<OutstandingBloc, OutstandingState>(
      bloc: outstandingBloc,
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

  Widget _buildDialogLoading(OutstandingModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildDialogContent(OutstandingModel model) {
    return AlertDialog(
      titlePadding:  EdgeInsets.all(0.dw),
      contentPadding: EdgeInsets.all(0.dw),
      insetPadding: EdgeInsets.all(20.dw),
      title: Container(
        color: model.status_t == "G" ? AppColors.green.shade700 : AppColors.red,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("   ALERT!",style: TextStyle(fontSize: 16.dw,color: AppColors.white),),
            IconButton(
              onPressed:()
              {
                  Navigator.pop(context);
              },
            icon:  Icon(Icons.close,color: AppColors.white,size: 23.dw,),
            ),
          ],
        ),
      ),

      content:Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              flex: 1,
              child: Image.asset("assets/images/silcaman.png"),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding:  EdgeInsets.symmetric(vertical: 10.dw,horizontal: 5.dw),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Dear Business Partner,",style: TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
                  _buildRow("As on Date", model.date),
                  _buildRow("Total Outstanding", model.outstanding),
                  _buildRow("Current Month Invoice value", model.invoice),
                  _buildRow("Available Credit Limit", model.avl_limit),
                  _buildDialogButton(model)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildRow(String text, String value){
    return Padding(
      padding:  EdgeInsets.symmetric(vertical:5.dh),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 4, child: Text(text,style: TextStyle(fontSize: 13.dw,fontWeight:FontWeight.w500),),),
          Expanded(flex: 3, child: Text(":  $value",style: TextStyle(fontSize: 13.dw),),),
        ],
      ),
    );
  }

  _buildDialogButton(OutstandingModel model){
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: model.status_t == "G" ? AppColors.green.shade700 : AppColors.red,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.dw)
        )
      ),
        onPressed: (){
          Navigator.pop(context);
        }, child: const Center(child: Text("OK"),)
    );
  }

  _buildAutoExpoDialogue() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        titlePadding:  EdgeInsets.all(0.dw),
        contentPadding: EdgeInsets.all(0.dw),
        insetPadding: EdgeInsets.all(20.dw),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 20.dw),
              child: Text("ALERT!",style: TextStyle(fontSize: 16.dw,color: AppColors.black, fontWeight: FontWeight.bold),),
            ),
            IconButton(
              onPressed:()
              {
                Navigator.pop(context);
              },
              icon:  Icon(Icons.close,color: AppColors.black,size: 23.dw,),
            ),
          ],
        ),

        content:Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: Image.asset("assets/images/silcaman.png"),
            ),
            Expanded(
              flex: 3,
              child: Padding(
                padding:  EdgeInsets.symmetric(vertical: 10.dw,horizontal: 5.dw),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0.dw),
                      child: Text("Auto Expo 2025 Registration",style: TextStyle(fontSize: 16.dw,fontWeight: FontWeight.bold),),
                    ),
                    ElevatedButton(
                        onPressed: () async {
                      Navigator.pushNamed(context, AppRoutes.autoRegistrationPage);
                    },
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.green),
                      child: const Text("Register Here"))
                  ],
                ),
              ),
            ),
          ],
        ),
      )
    );
  }

  /// Aging Popup

  _buildAgingDialog() async{
    await Future.delayed(const Duration(milliseconds: 50));
    return showDialog(
      context: context,
      builder: (ctx) => _buildAgingDialogBody(),
    );
  }

  _buildAgingDialogBody(){
    return BlocConsumer<AgingBloc, AgingState>(
      bloc: agingBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildAgingDialogLoading,
            content: _buildAgingDialogContent,
            success: _buildAgingDialogContent,
            failed: (form, __) => _buildAgingDialogContent(form));
      },
    );
  }

  Widget _buildAgingDialogLoading(AgingModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildAgingDialogContent(AgingModel model) {
    return AlertDialog(
      titlePadding:  EdgeInsets.all(0.dw),
      contentPadding: EdgeInsets.all(0.dw),
      insetPadding: EdgeInsets.all(20.dw),
      title: Container(
        color: (int.parse(model.total) >= 0) ? AppColors.green.shade700 : AppColors.red,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("   ALERT!",style: TextStyle(fontSize: 16.dw,color: AppColors.white),),
            IconButton(
              onPressed:()
              {
                Navigator.pop(context);
              },
              icon:  Icon(Icons.close,color: AppColors.white,size: 23.dw,),
            ),
          ],
        ),
      ),

      content:Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Image.asset("assets/images/silcaman.png"),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding:  EdgeInsets.symmetric(vertical: 10.dw,horizontal: 5.dw),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Dear Business Partner,",style: TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
                  _buildRow("As on Date",     model.date),
                  _buildRow("Range(0-60)",    model.range_0_60),
                  _buildRow("Range(61-90)",   model.range_61_90),
                  _buildRow("Range(91-120)",  model.range_91_120),
                  _buildRow("Range(121-150)", model.range_121_150),
                  _buildRow("Range(151-180)", model.range_151_180),
                  _buildRow("Range(181-210)", model.range_181_210),
                  _buildRow("Range(211-240)", model.range_211_240),
                  _buildRow("Range(241-300)", model.range_241_300),
                  _buildRow("Range(301-360)", model.range_301_360),
                  _buildRow("Range(361-720)", model.range_361_720),
                  _buildRow("Total", model.total),

                  _buildAgingDialogButton(model)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  _buildAgingDialogButton(AgingModel model){
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: (int.parse(model.total) >= 0) ? AppColors.green.shade700 : AppColors.red,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.dw)
            )
        ),
        onPressed: (){
          Navigator.pop(context);
        }, child: const Center(child: Text("OK"),)
    );
  }

}
