import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/homepage_bloc.dart';
import 'package:minda_sales/model/banner_model.dart';
import 'package:minda_sales/model/dashboard_model.dart';
import 'package:minda_sales/model/home_data_model.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/homepage_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:provider/provider.dart';
import '../routes/app_routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final CarouselController carouselController = CarouselController();

  int currentIndex = 0;

  late HomePageBloc homePageBloc;

  List images = [
    "assets/images/catalogue.png",
    "assets/images/newsletter.png",
    "assets/images/order.png",
    "assets/images/boy.png",
    "assets/images/catalogue.png",
    "assets/images/catalogue.png",
  ];


  @override
  void initState() {
    super.initState();
    final homePageService = Provider.of<HomePageService>(context, listen: false);
    homePageBloc = HomePageBloc(homePageService);
    homePageBloc.init();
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
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildBanner(dashboardModel.banner_data),
          _buildTiles(dashboardModel.data),
          _buildBottomImage(dashboardModel.banner_data)
        ],
      ),
    );
  }

  _buildBanner(List<BannerModel> banner) {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: CarouselSlider.builder(
        carouselController: carouselController,
        options: CarouselOptions(
            autoPlay: true,
            scrollPhysics: const BouncingScrollPhysics(),
            aspectRatio: 16 / 8,
            viewportFraction: 0.9.dw,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            }),
        itemCount: banner.length,
        itemBuilder: (BuildContext context, int index, int realIndex) {
          return Card(
            elevation: 5.dw,
            child: Padding(
              padding: EdgeInsets.all(5.0.dw),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(banner[index].imagePath,
                  scale: 5.dw,
                  fit: BoxFit.scaleDown,
                  //width: double.infinity,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  _buildTiles(List<HomeDataModel> homeDataModel) {
    return Padding(
      padding:  EdgeInsets.all(10.0.dw),
      child: GridView.builder(
        shrinkWrap: true,
        itemCount: homeDataModel.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 15.dw,
            childAspectRatio: 2/3,
            crossAxisSpacing: 15.dw,
          ),
          itemBuilder: (BuildContext context, int index){
            return InkWell(
              onTap: (){
                if(homeDataModel[index].fileName == "Catalogue Master"){
                          Navigator.pushNamed(context, AppRoutes.cataloguePage);
                        }
                if(homeDataModel[index].fileName == "Newletter Master"){
                  Navigator.pushNamed(context, AppRoutes.newsletterPage);
                }
              },
              child: Column(
                children: [
                  Container(
                    decoration:BoxDecoration(
                      borderRadius: BorderRadius.circular(10.dw),
                        gradient: LinearGradient(
                            begin: Alignment.bottomLeft,
                            end: Alignment.topRight,
                            colors: [
                              AppColors.blue,
                              AppColors.orangeShade300
                            ])),
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.dw),
                          gradient: LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.topRight,
                              colors: [
                                AppColors.blue,
                                AppColors.orangeShade300
                              ])),
                      child: Card(
                        margin: EdgeInsets.all(2.dw),
                        color: AppColors.white,
                        elevation: 5.dw,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.dw)),
                        child: Padding(
                          padding: EdgeInsets.all(10.dw),
                            child: Image.asset(
                              images[index],
                              fit: BoxFit.cover,
                              scale: 15.dw,
                            )),
                      ),
                    ),


                    // ElevatedButton(
                    //     onPressed: () {
                    //       if(homeDataModel[index].fileName == "Catalogue Master"){
                    //         Navigator.pushNamed(context, AppRoutes.cataloguePage);
                    //       }
                    //       // if(number == 2){
                    //       //   Navigator.pushNamed(context, AppRoutes.complainHistoryPage);
                    //       // }
                    //       // if(number == 3){
                    //       //   Navigator.pushNamed(context, AppRoutes.feedbackPage);
                    //       // }
                    //       // if(number == 4){
                    //       //   Navigator.pushNamed(context, AppRoutes.newsletterPage);
                    //       // }
                    //     },
                    //     style: ElevatedButton.styleFrom(
                    //         backgroundColor: Colors.transparent,
                    //         // elevation: 0,
                    //         fixedSize: Size(600.dw, 50.dh)
                    //     ),
                    //     child: Text(
                    //       homeDataModel[index].fileName,
                    //       style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.dw),
                    //     )),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.0.dw),
                    child: Text(
                      homeDataModel[index].fileName,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                          fontSize: 13.dw),
                    ),
                  ),
                ],
              ),
            );
          }),
    );


      Column(
      children: [
        _buildButtons("Catalogue",1),
        _buildButtons("Complain",2),
        _buildButtons("Feedback",3),
        _buildButtons("Newsletter",4),
      ],
    );
  }

  _buildBottomImage(List<BannerModel> banner){
    return Container(
      padding: EdgeInsets.all(20.dw),
      width: double.infinity,
      child: Card(
        elevation: 5.dw,
        child: Padding(
          padding: EdgeInsets.all(5.0.dw),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(banner[0].imagePath,
              scale: 5.dw,
              fit: BoxFit.cover,
              //width: double.infinity,
            ),
          ),
        ),
      ),
    );
  }

  _buildButtons(String title, int number) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw, horizontal: 30.dw),
      child: Container(
        decoration:BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [
                  AppColors.blue,
                  AppColors.orangeShade300
                ])),
        child: ElevatedButton(
            onPressed: () {
              if(number == 1){
                Navigator.pushNamed(context, AppRoutes.cataloguePage);
              }
              if(number == 2){
                Navigator.pushNamed(context, AppRoutes.complainHistoryPage);
              }
              if(number == 3){
                Navigator.pushNamed(context, AppRoutes.feedbackPage);
              }
              if(number == 4){
                Navigator.pushNamed(context, AppRoutes.newsletterPage);
              }
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
               // elevation: 0,
                fixedSize: Size(600.dw, 50.dh)),
            child: Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.dw),
            )),
      ),
    );
  }

}
