import 'package:flutter/material.dart';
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
      body: _buildBody(),
    );
  }

  _buildBody(){
    return Column(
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
    );
  }

  _buildBoldHeadingText(String title){
    return Container(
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
    );
  }

  _buildCard(){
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
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 5.dw),
          child: Column(
         //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                                  _buildProductDetailsColumn()
                ],
              ),
            ],
          ),
        ),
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
              _buildOrderIdRow(),
              const Divider(),
              _buildPendingQtyRow(),
              const Divider(),
              _buildCurrentShipmentRow(),
              const Divider(),
              _buildAddressRow()
            ],
          ),
        ));
  }


  _buildOrderIdRow() {
    return IntrinsicHeight(
      child: Row(
       // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildTitleText("Order Id"),
                _buildText("754W6327D327")
              ],
            ),
          ),
          const VerticalDivider(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildTitleText("Price"),
                _buildText("₹ 8300.00")
              ],
            ),
          ),

        ],
      ),
    );
  }

  _buildPendingQtyRow() {
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildTitleText("Qty ordered"),
                _buildText("10"),
              ],
            ),
          ),
          const VerticalDivider(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildTitleText("Qty Remaining"),
                _buildText("4")
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildCurrentShipmentRow() {
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildTitleText("Current Shipment"),
               _buildText("6")
              ],
            ),
          ),
          const VerticalDivider(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildTitleText("Order Date"),
              _buildText("16-Oct-2023")
            ],
            ),
          )
        ],
      ),
    );
  }

  _buildAddressRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildTitleText("Ship to"),
        _buildText("Aman Lock House Tale Wali Gali Chowk Faizabad, Up, India Faizabad Uttar ")
      ],
    );
  }

  _buildTitleText(String text){
    return  Text(
      text,
      style: TextStyle(
          fontSize: 14.dw,
          color: Colors.grey.shade700,
          fontWeight: FontWeight.w500),
    );
  }

  _buildText(String text){
    return  Text(text,style: TextStyle(
        fontSize: 13.dw,
        color: AppColors.black,
        fontWeight: FontWeight.w500),textAlign: TextAlign.center,);
  }


}
