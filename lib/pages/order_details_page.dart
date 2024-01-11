import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

import '../routes/app_routes.dart';
import '../themes/app_colors.dart';

class OrderDetailsPage extends StatefulWidget {
  const OrderDetailsPage({super.key});

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      bottomNavigationBar: _buildBottomBar(),
      body: _buildBody(),
    );
  }

  _buildBody(){
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeadingMainText("Order History Details"),
          _buildContainer(),
          _buildListCard()
        ],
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
          padding:  EdgeInsets.symmetric(horizontal: 5.0.dw),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
              ),
              IconButton(onPressed: (){
                Navigator.pushNamed(context, AppRoutes.editOrderPage);
              }, icon: const Icon(Icons.edit)),
            ],
          ),
        ),
      ),
    );
  }

  _buildContainer(){
    return Container(
    padding: EdgeInsets.all(10.dw),
    margin: EdgeInsets.all(10.dw),
      decoration: BoxDecoration(
      //  color: const Color(0xffF6F1F1FF),
        borderRadius: BorderRadius.circular(10.dw)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeadingText("Order Id"),
                    _buildHeaderCardText("A166/-7-23/1077"),
                  ],
                ),
              ),

              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeadingText("Date & Time"),
                    _buildHeaderCardText("2023-07-28 2:49:42"),
                  ],
                ),
              )
            ],
          ),
          Divider(
            height: 0.dw,
            color: AppColors.grey,
          ),
          Row(
          //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
              child: _buildHeadingText("Distributor Name"),
              ),
              Expanded(
                child:  _buildHeaderCardText("Aman Lock House")
              ),


            ],
          ),
          Divider(
            height: 0.dw,
            color: AppColors.grey,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeadingText("Shipping Address"),
              _buildHeaderCardText("Aman Lock House Tale Wali Gali Chowk Faizabad, Up, India Faizabad Uttar Pradesh 221308 India")
            ],
          ),
        ],
      ),
    );
  }


  Widget _buildListCard() {
    return ListView.builder(
      itemCount: 2,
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
          color: Colors.grey.shade100,
          elevation: 5.dw,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeadingText("Part Number"),
                  _buildText("T7017 KEYS FOR BAJAJ DISCOVER")
                ],
              ),
              Divider(
                height: 0.dw,
                color: AppColors.black,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildHeadingText("Billing Price"),
                      _buildText("10.62"),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildHeadingText("Quantity"),
                      _buildText("500")
                      //_buildText("₹${model.totalorderNetPrice}"),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildHeadingText("Total"),
                      _buildText("₹ 5305.00")
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },);
  }

  _buildHeaderCardText(String title) {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 13.dw,
            fontWeight: FontWeight.w500,
          fontFamily: "OpenSans-Bold",
            color: AppColors.blue,

        ),
      ),
    );
  }

  _buildText(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0.dw,vertical: 4.dw),
      child: Text(
        title,
        style: TextStyle(fontSize: 12.dw, fontWeight: FontWeight.bold),
      ),
    );
  }

  _buildHeadingText(String title) {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 12.dw,
            fontWeight: FontWeight.w600,
            color: AppColors.grey),
      ),
    );
  }

  _buildBottomBar(){
    return Padding(
      padding:  EdgeInsets.all(8.0.dw),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
           Text("*Excluding GST",style: TextStyle(color: AppColors.red,fontSize: 12.dw),),
          RichText(
            text:   TextSpan(

              children: <TextSpan>[
                TextSpan(text: "Disclaimer",style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.red,fontSize: 12.dw)),
                TextSpan(text: ' : Prices & the availability of products aresubject to change at the time of Invoicing. Management reserves the right to accept and exicute any order.',
                    style: TextStyle(color: AppColors.red,fontSize: 12.dw)),

              ],
            ),
          )
        ],
      ),
    );
  }
}
