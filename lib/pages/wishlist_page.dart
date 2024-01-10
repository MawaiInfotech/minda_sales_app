import 'package:flutter/material.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {

  List productName = ["A15001FLZ","A15001FFZ","A15001FLM","A15001FLY","A15001FLW","A15001FLX"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeadingMainText("My Wishlist"),
            _buildGridviewList()
          ],
        ),
      ),
    );
  }
  _buildHeadingMainText(String title){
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

  _buildGridviewList(){
    return GridView.builder(
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8.0.dw,
        crossAxisSpacing: 8.0.dw,
        childAspectRatio: 2/3
      ),
      padding: EdgeInsets.all(8.0.dw), 
      itemCount: productName.length, // total number of items
      itemBuilder: (context, index) {
        return Container(
          width: ScreenSizeConfig.getFullWidth,
          margin: EdgeInsets.all(10.dw),
          padding: EdgeInsets.all(1.5.dw),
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
           color: AppColors.white,
              borderRadius: BorderRadius.circular(10.dw)
            ),
            padding: EdgeInsets.all(10.dw),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImage(),
                 Text(productName[index],style: TextStyle(fontSize: 14.dw,fontWeight: FontWeight.w500),),
                  Text("YAMAHA",style: TextStyle(fontSize: 13.dw,fontWeight: FontWeight.w500),),
                _buildText("INR 281.5+GST(per box)"),
                _buildText("500(per box)"),
                _buildRemoveButton(index)
              ],
            ),
          ),
        );
      },
    );
  }

  _buildText(String title){
    return Text(title,
      style: TextStyle(
          fontSize: 12.dw,
          fontWeight: FontWeight.w500),
    );
  }

  _buildImage(){
    return  SizedBox(height: 60.dw,child:  Image.asset("assets/images/mindaIcon.png",),);
  }

  _buildCartButton() {
    return ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.white,
            side: const BorderSide(color: AppColors.grey)
        ),
        child:  Center(child: Text(" MOVE TO CART",style: TextStyle(color: AppColors.black,fontSize: 10.dw),)));
  }

  _buildRemoveButton(int index) {
    return ElevatedButton(
        onPressed: () {
         setState(() {
           productName.removeAt(index);
         });
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.white,
            side: const BorderSide(color: AppColors.grey)
        ),
        child:  Center(child: Text(" REMOVE FROM LIST",style: TextStyle(color: AppColors.black,fontSize: 10.dw),)));
  }
}
