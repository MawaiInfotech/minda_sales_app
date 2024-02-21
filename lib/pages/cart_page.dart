import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/cart_bloc.dart';
import 'package:minda_sales/bloc/cart_employee_list_bloc.dart';
import 'package:minda_sales/bloc/order_confirm_bloc.dart';
import 'package:minda_sales/bloc/remove_cart_item_bloc.dart';
import 'package:minda_sales/model/cart_employee_list_model.dart';
import 'package:minda_sales/model/cart_list_model.dart';
import 'package:minda_sales/model/cart_model.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/cart_employee_list_state.dart';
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

  late CartEmployeeListBloc cartEmployeeListBloc;

  late OrderConfirmBloc orderConfirmBloc;

  var token;
  var empCode;
  var userType;

  ValueNotifier<String> user = ValueNotifier("Select User");
  ValueNotifier<String> custCode = ValueNotifier("");



  @override
  void initState() {
    super.initState();
    productService = Provider.of<ProductService>(context, listen: false);
    final loginService = Provider.of<LoginService>(context, listen: false);
    token = loginService.getCurrentUser!.token!;
    empCode = loginService.getCurrentUser!.userId!;
    userType = loginService.getCurrentUser!.userType!;
    cartBloc = CartBloc(productService);
   userType == "E" ?null: cartBloc.init(token, empCode,empCode);
    removeCartItemBloc = RemoveCartItemBloc(productService);

    cartEmployeeListBloc = CartEmployeeListBloc(productService);
    cartEmployeeListBloc.init(token, empCode);
    orderConfirmBloc = OrderConfirmBloc(productService);
  }

  @override
  Widget build(BuildContext context) {
    return _buildBody();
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

  Widget _buildLoading(CartModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(CartModel model){
    return Scaffold(
      bottomNavigationBar: _bottomNavContainer(model),
      body:  Column(
        children: [
          _buildHeadingMainText("My Cart"),
         userType == "E" ? _buildCartEmployeeListBody() : const SizedBox(),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: model.data.length,
              itemBuilder: (BuildContext context, int index) {
                return _buildProductDetailsCard(model.data,index);
              },

            ),
          ),
        ],),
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
          padding:  EdgeInsets.all(8.0.dw),
          child: Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
          ),
        ),
      ),
    );
  }

  _buildCartEmployeeListBody(){
    return BlocConsumer<CartEmployeeListBloc, CartEmployeeListState>(
      bloc: cartEmployeeListBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildEmployeeLoading,
            content: _buildEmployeeContent,
            success: _buildEmployeeContent,
            failed: (form, __) => _buildEmployeeContent(form));
      },
    );
  }

  Widget _buildEmployeeLoading(List<CartEmployeeListModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget _buildEmployeeContent(List<CartEmployeeListModel> model){
    return InkWell(
      onTap: (){
        _buildUserListDialog(model);
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.5.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [AppColors.blue, AppColors.orangeShade300])),
        child: Container(
          alignment: Alignment.centerLeft,
          // height: 60.dh,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ValueListenableBuilder<String>(
            valueListenable: user,
            builder: (context, value, child) => Text(
              user.value,
              style: TextStyle(
                  color: (user.value ==
                      "Select User")
                      ? AppColors.grey.shade700
                      : AppColors.black),
            ),
          ),
        ),
      ),
    );
  }


  Future<void> _buildUserListDialog(List<CartEmployeeListModel> model) {
    final listNotifier = SearchableEmployeeListNotifier(model);
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            // actionsPadding: EdgeInsets.all(5.dw),
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            // contentPadding: EdgeInsets.all(10.dw),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Select or search division",
                  style:
                  TextStyle(fontSize: 16.dw, fontWeight: FontWeight.w500),
                ),
                TextFormField(
                  onChanged: listNotifier.filterBasedOn,
                  decoration:  InputDecoration(
                      hintText: "search here...",
                      hintStyle: TextStyle(fontSize: 14.dw),
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColors.black,
                        size: 22.dw,
                      )),
                )
              ],
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                height: 200.dw,
                child:ValueListenableBuilder<List<CartEmployeeListModel>>(
                    valueListenable: listNotifier,
                    builder: (context, list, widget){
                      return ListView.builder(
                          itemCount: list.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    user.value = list[index].customerName;
                                    custCode.value = list[index].custCode;
                                    Navigator.pop(context);
                                    cartBloc.init(token, empCode, custCode.value);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(list[index].customerName,style: TextStyle(fontSize: 15.dw),),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(5.0.dw),
                                  child: Divider(
                                    height: 0.8.dh,
                                    thickness: 1.dw,
                                    color: AppColors.grey,
                                  ),
                                )
                              ],
                            );
                          });
                    }
                )
            ),
            actionsPadding: EdgeInsets.symmetric(vertical: 0.dw),
            actions: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "close",
                    style: TextStyle(color: AppColors.black, fontSize: 18.dw),
                  ),
                ),
              )
            ],
          );
        });
  }

  _buildProductDetailsCard(List<CartListModel> model,int index){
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
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildImageRow(model,index),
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

  _buildImageRow(List<CartListModel> model,int index) {
    return SizedBox(
      width: 100.dw,
      height: 120.dw,
      child: Image.network(
        model[index].imagePath,
        alignment: Alignment.center,
        fit: BoxFit.scaleDown,
        //   height: 200.dw,
      ),
    );
  }

  _buildDetailsColumn(List<CartListModel> model, int index){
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
                Expanded(flex:4,child: _buildText("${model[index].moq} (per box)"))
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

  _buildRemoveButton(List<CartListModel> model, int index) {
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

  _removeItem(List<CartListModel> model, int index) async {
    await removeCartItemBloc.init(token, empCode, model[index].cartNo.toString());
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
    cartBloc.init(
        token,empCode,
        userType == "E" ? custCode.value : empCode
    );
    cartEmployeeListBloc.init(token, empCode);
  }


  _bottomNavContainer(CartModel model){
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
             Text(model.totalAmount,style:  TextStyle(fontWeight: FontWeight.w600,fontSize: 15.dw),),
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
              onPressed: (){
             _applyOrder();
              },
              child: const Center(child: Text("Proceed",)))
        ],
      ),
    );
  }

  _applyOrder() async {

    //print(data);
    await orderConfirmBloc.init(
        token, empCode,
        userType == "E" ? custCode.value : empCode
    );
    final state= orderConfirmBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
    cartBloc.init(
        token,
        empCode,
        userType =="E" ?   custCode.value : empCode
    );
    cartEmployeeListBloc.init(token, empCode);
    user.value= "Select User";
    custCode.value = "";
  }
}

class SearchableEmployeeListNotifier extends ValueNotifier<List<CartEmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
  //  print("INITIAL VALUE WAS $value");
  }

  late List<CartEmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.customerName.toLowerCase().startsWith(query)).toList();
    }
    notifyListeners();
  }
}
