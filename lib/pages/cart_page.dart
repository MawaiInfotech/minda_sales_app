import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/cart_bloc.dart';
import 'package:minda_sales/bloc/remove_cart_item_bloc.dart';
import 'package:minda_sales/model/cart_model.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/cart_state.dart';
import 'package:provider/provider.dart';

import '../routes/app_routes.dart';
import '../services/login_service.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

 // List partNumber = <String>["CO1557PKA","CO1557PKB","CO1557PKC","CO1557PKD","CO1557PKE",];

  late ProductService productService;

  late CartBloc cartBloc;

  late RemoveCartItemBloc removeCartItemBloc;

  var token;
  var userId;

  @override
  void initState() {
    super.initState();
    productService = Provider.of<ProductService>(context, listen: false);
    final loginService = Provider.of<LoginService>(context, listen: false);
    token = loginService.getCurrentUser!.token!;
    userId = loginService.getCurrentUser!.userId!;
    cartBloc = CartBloc(productService);
    cartBloc.init(token, userId);
    removeCartItemBloc = RemoveCartItemBloc(productService);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _bottomNavContainer(),

      body: _buildBody()
    );
  }

  _buildBody() {
    return BlocConsumer<CartBloc, CartState>(
      bloc: cartBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildLoading,
            content: _buildContent,
            success: _buildContent,
            failed: (form, __) => _buildContent(form));
      },
    );
  }

  Widget _buildLoading(List<CartModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<CartModel> model){
    return Column(
      children: [
        _buildHeadingMainText("My Cart"),
        Expanded(
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: model.length,
            itemBuilder: (BuildContext context, int index) {
              return _buildProductDetailsCard(model,index);
            },

          ),
        ),
      ],);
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
          padding:  EdgeInsets.all(8.0.dw),
          child: Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
          ),
        ),
      ),
    );
  }

  _buildProductDetailsCard(List<CartModel> model,int index){
    return  Container(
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
                  _buildImageRow(),
                  SizedBox(width: 20.dw,),
                  _buildDetailsColumn(model,index)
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
      height: 120.dw,
      child: Image.asset(
        "assets/images/silcaman.jpg",
        alignment: Alignment.center,
        fit: BoxFit.scaleDown,
        //   height: 200.dw,
      ),
    );
  }

  _buildDetailsColumn(List<CartModel> model, int index){
    return Expanded(
      child: Column(
        children: [
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Cart No")),
                Expanded(flex:4,child: _buildText(model[index].cartNo.toString()))

              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Desc")),
                Expanded(flex:4,child: _buildText(model[index].description))
              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("MOQ")),
                Expanded(flex:4,child: _buildText("${model[index].quantity} (per box)"))
              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Billing Price")),
                Expanded(flex:4,child: _buildText("INR ${model[index].ammount} + GST(per piece)"))
              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Piece")),
                Expanded(flex:4,child: _buildText(model[index].orderQty))
              ],
            ),
          ),
          _buildRemoveButton(model, index)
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

  _buildRemoveButton(List<CartModel> model, int index) {
    return ElevatedButton(
        onPressed: () {
          setState(() {
            _removeItem(model, index);
          });
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.white,
            side: const BorderSide(color: AppColors.grey)
        ),
        child:  Center(child: Text(" REMOVE FROM LIST",style: TextStyle(color: AppColors.black,fontSize: 12.dw),)));
  }

  _removeItem(List<CartModel> model, int index) async {
    await removeCartItemBloc.init(token, userId, model[index].cartNo.toString());
    final state= removeCartItemBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
    cartBloc.init(token, userId);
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
                    ,style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.red,fontSize: 12.dw)),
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
