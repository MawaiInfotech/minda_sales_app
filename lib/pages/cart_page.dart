import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  List partNumber = <String>["CO1557PKA","CO1557PKB","CO1557PKC","CO1557PKD","CO1557PKE",];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _bottomNavContainer(),

      body: Column(
        children: [
          _buildHeadingMainText("My Cart"),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: partNumber.length,
              itemBuilder: (BuildContext context, int index) {
                return _buildProductDetailsCard(index);
              },

            ),
          ),
      ],),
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
            ),
            IconButton(onPressed: (){
              Navigator.pushNamed(context, AppRoutes.editOrderPage);
            },
            icon: Icon(Icons.edit,size: 20.dw,))
          ],
        ),
      ),
    );
  }

  _buildProductDetailsCard(int index){
    return  Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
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
        //  color: AppColors.grey.shade200,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 5.dw),
          child: Column(
            //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildImageRow(),
                  SizedBox(width: 20.dw,),
                  _buildDetailsColumn(index)
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildImageRow() {
    return SizedBox(
      width: 100.dw,
      height: 100.dw,
      child: Image.asset(
        "assets/images/mindaIcon.png",
        alignment: Alignment.center,
        fit: BoxFit.scaleDown,
        //   height: 200.dw,
      ),
    );
  }

  _buildDetailsColumn(int index){
    return Expanded(
      child: Column(
        children: [
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Part No")),
                Expanded(flex:4,child: _buildText(partNumber[index]))

              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Desc")),
                Expanded(flex:4,child: _buildText("TRAN SOKYMAT T5"))
              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("MOQ")),
                Expanded(flex:4,child: _buildText("1 (per box)"))
              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Billing Price")),
                Expanded(flex:4,child: _buildText("INR 281.4+GST(per piece)"))
              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Piece")),
                Expanded(flex:4,child: _buildText("10"))
              ],
            ),
          ),
          _buildRemoveButton(index)
        ],
      ),
    );
  }

  _buildTitleText(String text){
    return  Text(
      text,
      style: TextStyle(
          fontSize: 11.dw,
          color: Colors.grey.shade700,
          fontWeight: FontWeight.w500),
    );
  }

  _buildText(String text){
    return  Text(text,style: TextStyle(
        fontSize: 11.dw,
        color: AppColors.black,
        fontWeight: FontWeight.w500),);
  }

  _buildRemoveButton(int index) {
    return ElevatedButton(
        onPressed: () {
          setState(() {
            partNumber.removeAt(index);
          });
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.white,
            side: const BorderSide(color: AppColors.grey)
        ),
        child:  Center(child: Text(" REMOVE FROM LIST",style: TextStyle(color: AppColors.black,fontSize: 14.dw),)));
  }

  _bottomNavContainer(){
    return Container(
      padding: EdgeInsets.all(10.dw),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
            Text("Total(INR): ",style: TextStyle(fontSize: 13.dw),),
            const Text("281.4",style: TextStyle(fontWeight: FontWeight.w500),),
          ],),
           Align(alignment:Alignment.centerRight,child: Text("*Excluding GST",style: TextStyle(color: AppColors.red,fontSize: 12.dw),)),
          RichText(
            text:   TextSpan(

              children: <TextSpan>[
                TextSpan(text: "Disclaimer"
                    ,style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.red,fontSize: 13.dw)),
                TextSpan(text: ' : Prices & the availability of products are subject to change at the time of Invoicing. Management reserves the right to accept and exicute any order.',
                    style: TextStyle(color: AppColors.red,fontSize: 12.dw),
                ),

              ],
            ),
          ),
          ElevatedButton(
              onPressed: (){},
              child: const Center(child: Text("Proceed",)))
        ],
      ),
    );
  }
}
