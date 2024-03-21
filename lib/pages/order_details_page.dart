import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/order_details_bloc.dart';
import 'package:minda_sales/model/order_details_model.dart';
import 'package:minda_sales/pages/edit_order_page.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/order_details_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../model/order_details_list_model.dart';
import '../themes/app_colors.dart';

class OrderDetailsPage extends StatefulWidget {
   OrderDetailsPage({super.key, required this.orderId});

  String orderId;



  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {

  late OrderService orderService;
  late LoginService loginService;
  late OrderDetailsBloc orderDetailsBloc;

  var token;

  final hasLoadedDataNotifier = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    orderService = Provider.of<OrderService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
    token = loginService.getCurrentUser!.token!;
    orderDetailsBloc = OrderDetailsBloc(orderService);
    orderDetailsBloc.init(token, widget.orderId);
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<OrderDetailsBloc, OrderDetailsState>(
      bloc: orderDetailsBloc,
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

  Widget _buildLoading(OrderDetailsModel model) {
    return const Center(child: CircularProgressIndicator(

    ));
  }

  Widget _buildContent(OrderDetailsModel model){
    return Scaffold(
      appBar:  AppTopBar("Order History Details"),
      bottomNavigationBar: _buildBottomBar(model),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeadingMainText("Order History Details",model),
            _buildContainer(model),
            _buildListCard(model.data)
          ],
        ),
      ),
    );
  }


  _buildHeadingMainText(String title,OrderDetailsModel model){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw,),
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        height: 50.dh,
        decoration:BoxDecoration(
            gradient:
            LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [
              AppColors.blue,
              AppColors.orangeShade300
            ])),
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 5.0.dw),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
              ),
              model.orderStatus == "Pending" ? IconButton(onPressed: (){
                Navigator.push(context, CupertinoPageRoute(
                    builder: (context) =>  EditOrderPage(token: token, orderId: widget.orderId,))).whenComplete(() => orderDetailsBloc.init(token, widget.orderId));
              }, icon: const Icon(Icons.edit))
                  :  Text(model.orderStatus,style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildContainer(OrderDetailsModel model){
    return Container(
    padding: EdgeInsets.all(10.dw),
    margin: EdgeInsets.all(10.dw),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.dw)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeadingText("Order Id"),
                    _buildHeaderCardText(model.orderNo),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeadingText("Date & Time"),
                    _buildHeaderCardText(model.orderDate),
                  ],
                ),
              )
            ],
          ),
          Divider(
            height: 0.dw,
            color: AppColors.grey,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
              child: _buildHeadingText("Distributor Name"),
              ),
              Expanded(
                child:  _buildHeaderCardText(model.name)
              ),
            ],
          ),
          Divider(
            height: 0.dw,
            color: AppColors.grey,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeadingText("Shipping Address"),
              _buildHeaderCardText(model.billingAddress)
            ],
          ),
        ],
      ),
    );
  }


  Widget _buildListCard(List<OrderDetailsListModel> model) {
    return ListView.builder(
      itemCount: model.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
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
          color: Colors.grey.shade100,
          elevation: 5.dw,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeadingText("Part Number"),
                  _buildText("${model[index].productCode} - ${model[index].description}")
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
                      _buildHeadingText("Billing Price"),
                      _buildText(model[index].rate),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildHeadingText("Quantity"),
                      _buildText(model[index].quantity)
                      //_buildText("₹${model.totalorderNetPrice}"),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildHeadingText("Total"),
                      _buildText("₹ ${model[index].amount}")
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },);
  }

  _buildHeaderCardText(String title) {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 13.dw,
            fontWeight: FontWeight.w500,
            fontFamily: "OpenSans-Bold",
            color: AppColors.blue,

        ),
      ),
    );
  }

  _buildText(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0.dw,vertical: 4.dw),
      child: Text(
        title,
        style: TextStyle(fontSize: 12.dw, fontWeight: FontWeight.bold),
      ),
    );
  }

  _buildHeadingText(String title) {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 12.dw,
            fontWeight: FontWeight.w600,
            color: AppColors.grey),
      ),
    );
  }

  _buildBottomBar(OrderDetailsModel model){
    return Padding(
      padding:  EdgeInsets.all(8.0.dw),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          RichText(
            text:   TextSpan(

              children: <TextSpan>[
                TextSpan(text: "Total Price :  ₹ ",style: TextStyle(fontWeight: FontWeight.w500,color: AppColors.black,fontSize: 16.dw)),
                TextSpan(text: model.totalAmount.toString(),
                    style: TextStyle(color: AppColors.black,fontSize: 17.dw,fontWeight: FontWeight.w500)),

              ],
            ),
          ),
           Text("*Excluding GST",style: TextStyle(color: AppColors.red,fontSize: 12.dw),),
          RichText(
            text:   TextSpan(

              children: <TextSpan>[
                TextSpan(text: "Disclaimer",style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.red,fontSize: 12.dw)),
                TextSpan(text: ' : Prices & the availability of products are subject to change at the time of Invoicing. Management reserves the right to accept and execute any order.',
                    style: TextStyle(color: AppColors.red,fontSize: 12.dw)),

              ],
            ),
          )
        ],
      ),
    );
  }
}
