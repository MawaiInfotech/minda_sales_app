import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:minda_sales/pages/order_details_page.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../themes/app_colors.dart';

class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.dw, horizontal: 10.dw),
              child: Container(
                decoration:
                BoxDecoration(border: Border.all(color: AppColors.black)),
                child: Padding(
                  padding: EdgeInsets.all(5.0.dw),
                  child: Text(
                    "Order History",
                    style:
                    TextStyle(fontSize: 20.dw, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),

            _buildCard(),
          ],
        ),
      ),
    );
  }

  _buildCard(){
    return ListView.builder(
      itemCount: 5,
      shrinkWrap: true,
      physics: ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 10.dw),
          child: Card(
            color: AppColors.grey.shade200,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildText("Status", AppColors.black),
                    Image.asset("assets/images/dispatched.jpeg", scale: 10.dw,)
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [_buildHeading(), _buildColon(), _buildSideText()],
                ),
                Divider(
                  height: 5.dh,
                  color: AppColors.black,
                ),
                Padding(
                  padding: EdgeInsets.all(8.0.dw),
                  child: Center(
                      child: Text(
                        "Freight & GST will be extra",
                        style: TextStyle(fontSize: 20.dw, fontWeight: FontWeight.bold),
                      )),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildElevatedButton("Cancel Order", "assets/images/delete_order.png"),
                    Padding(
                      padding: EdgeInsets.all(8.0.dw),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, CupertinoPageRoute(
                              builder: (context) => OrderDetailsPage()));
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.white,
                            fixedSize: Size(175.dw, 50.dh)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              "Details",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18.dw,
                                  color: AppColors.black),
                            ),
                            Image.asset(
                              "assets/images/right-arrow.png",
                              scale: 20.dw,
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  _buildText(String title, Color color) {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 18.dw, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }

  _buildHeading() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildText("Order Number", AppColors.black),
        _buildText("Total Price", AppColors.black),
        _buildText("Placed On", AppColors.black),
        _buildText("ERP Order No.", AppColors.black),
        _buildText("Order Status", AppColors.black),
      ],
    );
  }

  _buildColon() {
    return Column(
      children: [
        _buildText(":", AppColors.black),
        _buildText(":", AppColors.black),
        _buildText(":", AppColors.black),
        _buildText(":", AppColors.black),
        _buildText(":", AppColors.black),
      ],
    );
  }

  _buildSideText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildText("A247/32/3", AppColors.black),
        Padding(
          padding: EdgeInsets.all(8.0.dw),
          child: Text(
            "₹ 8300.00",
            style: TextStyle(
                fontSize: 18.dw, fontWeight: FontWeight.w600, color: AppColors.black),
          ),
        ),
        _buildText("01-Dec-2023", AppColors.black),
        _buildText("", AppColors.black),
        _buildText("Order Approved", Colors.green),

      ],
    );
  }

  _buildElevatedButton(String title,  String image) {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: ElevatedButton(
        onPressed: (){},
        style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.white, fixedSize: Size(175.dw, 50.dh)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              title,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.dw,
                  color: AppColors.black),
            ),
            Image.asset(
              image,
              scale: 3.dw,
            ),
          ],
        ),
      ),
    );
  }
}
