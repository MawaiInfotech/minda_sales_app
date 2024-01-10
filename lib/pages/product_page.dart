import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import '../themes/app_colors.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {

  TextEditingController quantityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      body: Column(
        children: [
          _buildBoldHeadingText("Products"),
          _buildSearchField(),
          Expanded(
            child: ListView(
              shrinkWrap: true,
              children: [
                _buildCard(),
                _buildCard(),
                _buildCard(),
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

  _buildSearchField() {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: TextField(
        onChanged: (String){},
        decoration: InputDecoration(
          hintText: "Search Product",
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

  _buildCard(){
    return Container(
      margin: EdgeInsets.all(5.dw),
      width: ScreenSizeConfig.getFullWidth,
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
                children: [
                  _buildImageRow(),
                  _buildProductDetailsColumn()
                ],
              ),
              _buildCartButtonRow(),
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
              _buildPriceQuantityRow(),
              SizedBox(
                height: 10.dw,
              ),
              _buildItemQuantityRow(),
              SizedBox(
                height: 10.dh,
              ),
            ],
          ),
        ));
  }

  _buildHeadingText(String title){
    return Padding(padding: EdgeInsets.only(bottom: 10.dw),
    child: Text(title, style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.dw),),
    );
  }


  _buildCartButtonRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildWishlistButton(),
        SizedBox(width: 10.dw,),
        _buildAddToCartButton()
      ],
    );
  }

  _buildWishlistButton() {
    return Expanded(
      child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.white,
            side: const BorderSide(color: AppColors.grey)
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border,color: AppColors.black,),
              Text(" WISHLIST",style: TextStyle(color: AppColors.black),),

            ],
          )),
    );
  }

  _buildAddToCartButton() {
    return Expanded(
      child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
          child: const Text("Add To Cart")),
    );
  }

  _buildMRPDiscountRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitleText("MRP"),
            _buildText(NumberFormat.currency(
              symbol: '₹ ',
              locale: "HI",
              decimalDigits: 2,
            ).format(1234)),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitleText("Discount"),
            _buildText(NumberFormat.currency(
              symbol: '₹ ',
              locale: "HI",
              decimalDigits: 2,
            ).format(20)),
          ],
        ),
      ],
    );
  }

  _buildPriceQuantityRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitleText("Price"),
            _buildText(NumberFormat.currency(
              symbol: '₹ ',
              locale: "HI",
              decimalDigits: 2,
            ).format(12304)),

          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitleText("Pack QTY"),
            _buildText("10"),
          ],
        ),
      ],
    );
  }

  _buildTitleText(String text){
    return  Text(
      text,
      style: TextStyle(
          fontSize: 15.dw,
          color: Colors.grey.shade700,
          fontWeight: FontWeight.w500),
    );
  }

  _buildText(String text){
    return  Text(text,style: TextStyle(
        fontSize: 14.dw,
        color: AppColors.black,
        fontWeight: FontWeight.w500),);
  }

  _buildItemQuantityRow() {
    return Row(
      children: [
        _buildTitleText("QTY : "),
        SizedBox(width: 20.dw,),
        _buildQtyTextField()
      ],
    );
  }

  _buildQtyTextField(){
    return Expanded(
      child: SizedBox(
        height: 35.dw,
        child: TextField(
          controller: quantityController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: "Enter quantity",
            hintStyle: TextStyle(
              fontSize: 15.dw
            ),
            enabledBorder: _border(),
            focusedBorder: _border(),
            contentPadding: EdgeInsets.all(10.dw)
          ),
        ),
      ),
    );
  }

  _border() => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.dh),
      borderSide: const BorderSide(color: AppColors.black));
}


