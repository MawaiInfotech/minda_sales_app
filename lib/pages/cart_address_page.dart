import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/cart_address_bloc.dart';
import 'package:minda_sales/model/cart_address_model.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/cart_address_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:minda_sales/widgets/drawer_screen.dart';
import 'package:provider/provider.dart';

import '../bloc/order_confirm_bloc.dart';
import '../services/product_service.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class CartAddressPage extends StatefulWidget {
   CartAddressPage({super.key, required this.token, required this.userCode});

  String token;
  String userCode;


  @override
  State<CartAddressPage> createState() => _CartAddressPageState();
}

class _CartAddressPageState extends State<CartAddressPage> {

  TextEditingController nameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  bool rememberMe = false;

  late OrderService orderService;

  late ProductService productService;

  late CartAddressBloc cartAddressBloc;

  late OrderConfirmBloc orderConfirmBloc;

  var empCode;
  var userType;


  @override
  void initState() {
    super.initState();
    orderService = Provider.of<OrderService>(context, listen: false);
    productService = Provider.of<ProductService>(context, listen: false);
    final loginService =  Provider.of<LoginService>(context, listen: false);
    empCode = loginService.getCurrentUser!.userId!;
    userType = loginService.getCurrentUser!.userType!;
    cartAddressBloc = CartAddressBloc(orderService);
    cartAddressBloc.init(widget.token, widget.userCode);
    orderConfirmBloc = OrderConfirmBloc(productService);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppTopBar("Address"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<CartAddressBloc, CartAddressState>(
      bloc: cartAddressBloc,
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

  Widget _buildLoading(CartAddressModel model) {
    return const Center(child: CircularProgressIndicator(

    ));
  }

  Widget _buildContent(CartAddressModel model){
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildCheckBoxRow(model),
          _buildTextField(Icons.person_outline_outlined,"Enter Name", nameController),
          _buildDetailsTextField(),
          _buildTextField(Icons.location_city_outlined,"Enter City", cityController),
          _buildTextField(Icons.location_city_sharp,"Enter State", stateController),
          _buildTextField(Icons.location_on_outlined,"Enter Pin Code", pinCodeController),
          _buildPhoneTextField("Enter Mobile Number", phoneController),
          _buildButton()
        ],
      ),
    );
  }

  _buildCheckBoxRow(CartAddressModel model){
    return Row(
      children: [
        Checkbox(
            value: rememberMe,
            onChanged: (val){
              setState(() {
                rememberMe = val!;
                if(rememberMe == true){
                  nameController.text = model.name;
                  addressController.text = model.address;
                  cityController.text = model.city;
                  stateController.text = model.state;
                  pinCodeController.text = model.pincode;
                  phoneController.text = model.mob_no;
                }
                else if(rememberMe == false){
                  nameController.clear();
                  addressController.clear();
                  cityController.clear();
                  stateController.clear();
                  pinCodeController.clear();
                  phoneController.clear();
                }
              });
            }
        ),
        const Text(
          'Shopping address is same as billing address',
          style: TextStyle(fontSize: 14, color: Colors.black),
        )
      ],
    );
  }

  _buildTextField(IconData icon,String hintText, TextEditingController controller){
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
      padding: EdgeInsets.all(1.5.dw),
      decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                AppColors.blue,
                AppColors.orangeShade300
              ])),
      child: Container(
       // height: 50.dw,
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10.dw)
        ),
        child: TextField(
          controller: controller,
          style: TextStyle(
              fontSize: 15.dw
          ),
          decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(
                  fontSize: 16.dw
              ),
              prefixIcon: Icon(icon),
              border: InputBorder.none,
             // contentPadding: EdgeInsets.symmetric(horizontal:10.dw)
          ),
        ),
      ),
    );
  }

  _buildPhoneTextField(String hintText, TextEditingController controller){
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
      padding: EdgeInsets.all(1.5.dw),
      decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                AppColors.blue,
                AppColors.orangeShade300
              ])),
      child: Container(
       // height: 50.dw,
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10.dw)
        ),
        child: TextField(
          controller: controller,
          style: TextStyle(
              fontSize: 15.dw
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
                fontSize: 16.dw
            ),
            prefixIcon: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 8.0.dw),
              child: const Text("+91",),
            ),
            prefixIconConstraints: const BoxConstraints(),
            border: InputBorder.none,
            // contentPadding: EdgeInsets.symmetric(horizontal:10.dw)
          ),
        ),
      ),
    );
  }

  _buildDetailsTextField(){
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
      padding: EdgeInsets.all(1.5.dw),
      decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                AppColors.blue,
                AppColors.orangeShade300
              ])),
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10.dw)
        ),
        child: TextField(
          controller: addressController,
          maxLines: 2,
          style: TextStyle(
              fontSize: 15.dw
          ),
          decoration: InputDecoration(
              hintText: "Enter Full Address",
              hintStyle: TextStyle(
                  fontSize: 16.dw
              ),
              prefixIcon: const Icon(Icons.location_history_outlined),
              border: InputBorder.none,
             // contentPadding: EdgeInsets.all(10.dw)
          ),
        ),
      ),
    );
  }

  _buildButton(){
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 10.dw),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.red,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.dw)
          )
        ),
          onPressed: (){
              _applyOrder();
          },
          child: const Center(child: Text("Place Your Order")),),
    );
  }

  _applyOrder() async {
    await orderConfirmBloc.init(
        widget.token, empCode,
        userType == "E" ? widget.userCode : empCode,nameController.text,addressController.text,
      cityController.text, stateController.text,pinCodeController.text,phoneController.text
    );
    final state= orderConfirmBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) =>  DrawerScreen(false)),
          );
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });

  }
}
