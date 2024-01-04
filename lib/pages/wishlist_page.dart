import 'package:flutter/material.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {

  List productName = ["Key1","Key2","Key3","Key4"];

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
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.grey),
            borderRadius: BorderRadius.circular(10.dw)
          ),
          padding: EdgeInsets.all(10.dw),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImage(),
               Text(productName[index]),
               const Text("₹ 5305.00",style: TextStyle(fontWeight: FontWeight.bold),),
              _buildCartButton(),
              _buildRemoveButton(index)
            ],
          ),
        );
      },
    );
  }

  _buildImage(){
    return  SizedBox(height: 100,child:  Image.asset("assets/images/mindaIcon.png",),);
  }

  _buildCartButton() {
    return ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.white,
            side: BorderSide(color: AppColors.grey)
        ),
        child: Center(child: Text(" MOVE TO CART",style: TextStyle(color: AppColors.black),)));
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
        child: const Center(child: Text(" REMOVE FROM LIST",style: TextStyle(color: AppColors.black),)));
  }
}
