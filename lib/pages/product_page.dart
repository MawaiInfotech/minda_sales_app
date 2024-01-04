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

  late int _count;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _count = 0;
  }

  void onAdd() {
    setState(() => _count += 1);
  }

  void onSubtract() {
    if (_count > 0) {
      setState(() => _count -= 1);
    }
  }

  void refreshCount() {
    setState(() => _count = 0);
  }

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
      width: ScreenSizeConfig.getFullWidth,
      decoration:BoxDecoration(gradient: LinearGradient(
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
                crossAxisAlignment: CrossAxisAlignment.start,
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
              _buildItemQuantityRow()
            ],
          ),
        ));
  }

  _buildHeadingText(String title){
    return Padding(padding: EdgeInsets.only(bottom: 10.dw),
    child: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.dw),),
    );
  }

  _buildText(String title){
    return Padding(padding: EdgeInsets.only(bottom: 8.dw),
    child: Text(title, style: TextStyle(fontWeight: FontWeight.w500),),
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
            side: BorderSide(color: AppColors.grey)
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

  _buildPriceQuantityRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Price",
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
              ).format(12304),
              maxLines: 2,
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
              "Pack QTY",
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
        ),
      ],
    );
  }

  _buildItemQuantityRow() {
    return Something(
      _count,
      onAdd: onAdd,
      onSubtract: onSubtract,
    );
  }

  _border() => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.dh),
      borderSide: const BorderSide(color: AppColors.black));
}

class Something extends StatefulWidget {
  final int count;
  final VoidCallback onAdd, onSubtract;
  const Something(
      this.count, {
        required this.onAdd,
        required this.onSubtract,
        super.key,
      });

  @override
  State<Something> createState() => _SomethingState();
}

class _SomethingState extends State<Something> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        InkWell(
          onTap: widget.onSubtract,
          child: Container(
            padding: EdgeInsets.all(5.dw),
            width: 60.dw,
            decoration: BoxDecoration(
                color: const Color(0xffdcdcdc),
                borderRadius: BorderRadius.circular(5.dw)),
            child: Icon(
              Icons.remove,
              size: 18.dw,
            ),
          ),
        ),
        SizedBox(
          width: 6.dw,
        ),
        SizedBox(
          width: 80.dw,
          height: 35.dh,
          child: Center(child: Text(widget.count.toString())),
        ),
        SizedBox(
          width: 6.dw,
        ),
        InkWell(
          onTap: widget.onAdd,
          child: Container(
            width: 60.dw,
            padding: EdgeInsets.all(5.dw),
            decoration: BoxDecoration(
                color: const Color(0xffdcdcdc),
                borderRadius: BorderRadius.circular(5.dw)),
            child: Icon(
              Icons.add,
              size: 18.dw,
            ),
          ),
        )
      ],
    );
  }
}
