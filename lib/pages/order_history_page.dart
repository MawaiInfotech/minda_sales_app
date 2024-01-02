import 'package:flutter/material.dart';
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
      body: Column(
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
        ],
      ),
    );
  }
}
