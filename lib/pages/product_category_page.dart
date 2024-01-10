import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:minda_sales/routes/app_routes.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class ProductCategoryPage extends StatefulWidget {
  const ProductCategoryPage({super.key});

  @override
  State<ProductCategoryPage> createState() => _ProductCategoryPageState();
}

class _ProductCategoryPageState extends State<ProductCategoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildCard(),

    );
  }

  _buildCard(){
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeadingText("Category"),
          _buildSearchField(),
          _buildGrid()
        ],
      ),);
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

  _buildSearchField() {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: TextField(
        onChanged: (String){},
        decoration: InputDecoration(
          hintText: "Search Category",
          fillColor: AppColors.white,
          hintStyle: const TextStyle(color: AppColors.black),
          filled: true,
          prefixIcon: Icon(
            Icons.search,
            color: AppColors.black,
            size: 20.dw,
          ),
          contentPadding: EdgeInsets.all(10.dw),
          focusedBorder: _border(),
          disabledBorder: _border(),
          enabledBorder: _border(),
        ),
      ),
    );
  }

  _buildGrid(){
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(10.0.dw),
        child: GridView.builder(
            shrinkWrap: true,
            itemCount:10,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 22.dw,
              childAspectRatio: 7.dh/8.dw,
              crossAxisSpacing: 20.dw,
            ),
            itemBuilder: (BuildContext context, int index) {
              return InkWell(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.productDetailPage);
                },
                child: Container(
                  decoration:BoxDecoration(
                    borderRadius: BorderRadius.circular(10.dw),
                      gradient: LinearGradient(
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                      colors: [
                        AppColors.blue,
                        AppColors.orangeShade300
                      ])),
                  child: Card(
                    color: AppColors.white,
                    elevation: 20.dw,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.dw)),
                    child: Column(
                      children: [
                        Expanded(child: Center(child: Image.asset("assets/images/mindaIcon.png",fit: BoxFit.cover, scale: 8.dw,))),
                        Padding(
                          padding: EdgeInsets.all(10.0.dw),
                          child: Text("Car Key Shells",
                            maxLines: 2,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.black,
                                fontSize: 14.dw),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),),
    );
  }

  _border() => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.dh),
      borderSide: const BorderSide(color: AppColors.black));
}
