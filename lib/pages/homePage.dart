import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/themes/app_colors.dart';

import '../routes/app_routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final CarouselController carouselController = CarouselController();

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.lightGrey,
        body: ListView(
          shrinkWrap: true,
          children: [_buildBanner(), _buildTiles()],
        ));
  }

  _buildBanner() {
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
        itemCount: 3,
        itemBuilder: (BuildContext context, int index, int realIndex) {
          return Card(
            elevation: 5.dw,
            child: Padding(
              padding: EdgeInsets.all(5.0.dw),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  "assets/images/mindaIcon.png",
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

  _buildTiles() {
    return Column(
      children: [
        _buildButtons("Catalogue",1),
        _buildButtons("Complain",2),
        _buildButtons("Feedback",3),
        _buildButtons("Newsletter",4),
      ],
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
