import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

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
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8.dw, horizontal: 10.dw),
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(color: AppColors.black),
              ),
              child: Padding(
                padding: EdgeInsets.all(5.0.dw),
                child: Text(
                  "Order History Details",
                  style:
                  TextStyle(fontSize: 20.dw, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          _buildListCard()
        ],
      ),
    );
  }

  Widget _buildListCard() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 10.dw),
      child: Card(
        color: Colors.grey.shade100,
        elevation: 10.dw,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeadingText("Placed On"),
                    _buildText("01-Dec-2023"),
                  ],
                ),
                SizedBox(
                  height: 90.dh,
                  child: VerticalDivider(
                    width: 10.dw,
                    color: AppColors.black,
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeadingText("Order Number"),
                    _buildText("784845421"),
                  ],
                )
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeadingText("Product Code"),
                    _buildText("TA50061300"),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeadingText("Product Value"),
                    Padding(
                      padding: EdgeInsets.all(8.0.dw),
                      child: Text(
                        "₹ 8,300.00",
                        style: TextStyle(fontSize: 18.dw, fontWeight: FontWeight.bold),
                      ),
                    ),

                  ],
                )
              ],
            ),
            Divider(
              height: 0.dw,
              color: AppColors.black,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeadingText("Product Description"),
                _buildText("Bonn SS304 wardrobe handle 320mm(PVD)")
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
                    _buildHeadingText("Item Qty"),
                    _buildText("40 Pc"),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildHeadingText("Total Value"),
                    Padding(
                      padding: EdgeInsets.all(8.0.dw),
                      child: Text(
                       "₹ 24,900.00",
                        style: TextStyle(fontSize: 18.dw, fontWeight: FontWeight.bold),
                      ),
                    ),
                    //_buildText("₹${model.totalorderNetPrice}"),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeadingText("Status"),
                    Padding(
                      padding: EdgeInsets.all(8.0.dw),
                      child: Text(
                        "Dispatched",
                        style: TextStyle(
                            fontSize: 20.dw,
                            color: Colors.green,
                            fontWeight: FontWeight.bold),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  _buildText(String title) {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: Text(
        title,
        style: TextStyle(fontSize: 18.dw, fontWeight: FontWeight.bold),
      ),
    );
  }

  _buildHeadingText(String title) {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 16.dw,
            fontWeight: FontWeight.w600,
            color: AppColors.grey),
      ),
    );
  }
}
