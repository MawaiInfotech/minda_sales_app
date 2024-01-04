import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../themes/app_colors.dart';

class OutstandingPage extends StatefulWidget {
  const OutstandingPage({super.key});

  @override
  State<OutstandingPage> createState() => _OutstandingPageState();
}

class _OutstandingPageState extends State<OutstandingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildBoldHeadingText("Outstanding Summary"),
          Expanded(
            child: ListView(
              shrinkWrap: true,
              children: [
                _buildCard(),
                _buildCard(),
                _buildCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildBoldHeadingText(String title){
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

  _buildCard(){
    return Container(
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
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 5.dw),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildImageRow(),
                  _buildProductDetailsColumn()
                ],
              ),
            //  _buildCartButtonRow(),
            ],
          ),
        ),
      ),
    );
  }

  _buildImageRow() {
    return SizedBox(
      width: 170.dw,
      height: 100.dw,
      child: Image.asset(
        "assets/images/mindaIcon.png",
        alignment: Alignment.center,
        fit: BoxFit.scaleDown,
        //   height: 200.dw,
      ),
    );
  }

  _buildProductDetailsColumn() {
    return Expanded(
        flex: 3,
        child: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeadingText("Product Code",),
              _buildHeadingText("Product Name",),
              _buildMRPDiscountRow(),
              SizedBox(
                height: 10.dh,
              ),
              _buildPendingQtyRow(),
              SizedBox(
                height: 10.dw,
              ),
              _buildExpDateRow()
            ],
          ),
        ));
  }

  _buildHeadingText(String title){
    return Padding(padding: EdgeInsets.only(bottom: 10.dw),
      child: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.dw),),
    );
  }

  _buildMRPDiscountRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              " MRP",
              style: TextStyle(
                  fontSize: 17.dw,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500),
            ),
            Text(
              NumberFormat.currency(
                symbol: '₹ ',
                locale: "HI",
                decimalDigits: 2,
              ).format(1234),
              style: TextStyle(
                  fontSize: 17.dw,
                  color: AppColors.black,
                  fontWeight: FontWeight.w500),
            )
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Discount",
              style: TextStyle(
                  fontSize: 17.dw,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500),
            ),
            Text(
              NumberFormat.currency(
                symbol: '₹ ',
                locale: "HI",
                decimalDigits: 2,
              ).format(20),
              style: TextStyle(
                  fontSize: 17.dw,
                  color: AppColors.black,
                  fontWeight: FontWeight.w500),
            )
          ],
        ),
      ],
    );
  }

  _buildPendingQtyRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Pending Quantity",
          style: TextStyle(
              fontSize: 17.dw,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500),
        ),
        Text("10",style: TextStyle(
            fontSize: 17.dw,
            color: AppColors.black,
            fontWeight: FontWeight.w500),)
      ],
    );
  }

  _buildExpDateRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Expected Date",
          style: TextStyle(
              fontSize: 17.dw,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500),
        ),
        Text("01-Aug-2024",style: TextStyle(
            fontSize: 17.dw,
            color: AppColors.black,
            fontWeight: FontWeight.w500),)
      ],
    );
  }


}
