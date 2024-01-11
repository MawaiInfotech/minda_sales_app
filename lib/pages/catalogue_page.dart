import 'package:flutter/material.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class CataloguePage extends StatefulWidget {
  const CataloguePage({super.key});

  @override
  State<CataloguePage> createState() => _CataloguePageState();
}

class _CataloguePageState extends State<CataloguePage> {

  List name = [
    "AIR 4 REMOTE RANGE",
    "ART KEYS COLLECTION PART 1",
    "BLADE RANGE(Vol.1.1)",
    "CAR KEY SHELL",
    "CHIPOLO",
    "DELTA FO",
    "DUO",
    "DUO LITE",
    "FAST COPY PLUS",
    "FLASH 008"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeadingText("Catalogue"),
            _buildCatalogueList()
          ],
        ),
      ),
    );
  }

  _buildHeadingText(String title){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw, horizontal: 8.dw),
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        decoration:BoxDecoration(gradient: LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [
              AppColors.blue,
              AppColors.orangeShade300
            ])),
        child: Padding(
          padding: EdgeInsets.all(8.0.dw),
          child: Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
          ),
        ),
      ),
    );
  }

  _buildCatalogueList(){
    return ListView.builder(
      itemCount: name.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
       return Container(
         width: ScreenSizeConfig.getFullWidth,
         margin: EdgeInsets.all(10.dw),

         decoration:BoxDecoration(
             borderRadius: BorderRadius.circular(5.dw),
             gradient: LinearGradient(
                 begin: Alignment.bottomLeft,
                 end: Alignment.topRight,
                 colors: [
                   AppColors.blue,
                   AppColors.orangeShade300
                 ])),
          child: Card(
            margin: EdgeInsets.all(1.5.dw),
            color: AppColors.grey.shade100,
            child: Padding(
              padding:  EdgeInsets.all(8.0.dw),
              child: Row(
                children: [
                  _buildImage(),
                  Expanded(
                    child: Padding(
                      padding:  EdgeInsets.only(left: 8.0.dw),
                      child: Text(name[index],style:  TextStyle(color: AppColors.black,fontSize: 13.dw),),
                    ),
                  ),
                  Image.asset("assets/images/download.png",scale: 15,)
                ],
              ),
            ),
          ),
        );
      },);
  }

  _buildImage(){
    return Image.asset("assets/images/mindaIcon.png",height: 50.dw,width: 50.dw,);
  }

}
