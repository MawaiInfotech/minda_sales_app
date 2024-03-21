import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/order_history_bloc.dart';
import 'package:minda_sales/model/order_history_model.dart';
import 'package:minda_sales/pages/order_details_page.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/order_history_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:provider/provider.dart';

import '../services/login_service.dart';
import '../themes/app_colors.dart';

class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {

  late OrderService orderService;
  late OrderHistoryBloc orderHistoryBloc;

  var token;
  var userId;

  @override
  void initState() {
    super.initState();
    orderService = Provider.of<OrderService>(context, listen: false);
    final loginService = Provider.of<LoginService>(context, listen: false);
    token = loginService.getCurrentUser!.token!;
    userId = loginService.getCurrentUser!.userId!;
    orderHistoryBloc = OrderHistoryBloc(orderService);
    orderHistoryBloc.init(token, userId);
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody()
    );
  }

  _buildBody() {
    return BlocConsumer<OrderHistoryBloc, OrderHistoryState>(
      bloc: orderHistoryBloc,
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

  Widget _buildLoading(List<OrderHistoryModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<OrderHistoryModel> model) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeadingText("Order History"),
          _buildCard(model),
        ],
      ),
    );
  }

  _buildHeadingText(String title){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw,),
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        decoration:BoxDecoration(
            gradient: LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [
              AppColors.blue,
              AppColors.orangeShade300
            ],
            ),
        ),
        child: Padding(
          padding: EdgeInsets.all(8.0.dw),
          child: Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
          ),
        ),
      ),
    );
  }

  _buildCard(List<OrderHistoryModel> model){
    return ListView.builder(
      itemCount: model.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 10.dw),
          child: Container(
            decoration:BoxDecoration(
              borderRadius: BorderRadius.circular(5.dw),
                gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [
                  AppColors.blue,
                  AppColors.orangeShade300
                ],
                ),
            ),
            child: Card(
              margin: EdgeInsets.all(1.5.dw),
              color: AppColors.grey.shade200,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 _buildStatusRow(model,index),
                 _buildCardRow("Order id", model[index].orderNo),
                 _buildCardRow("Total Amount", model[index].totalAmount),
                 _buildCardRow("Distributor", model[index].custName),
                 _buildCardRow("Remark", ""),
                 _buildCardRow("Date", model[index].orderDate),
                  Divider(
                    height: 5.dh,
                    color: AppColors.black,
                  ),
                  _buildElevatedButton(model,index)
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  _buildStatusRow(List<OrderHistoryModel> model,int index){
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildText("Status", AppColors.black),
        Image.asset("assets/images/${model[index].orderStatus}.png", scale: 20.dw,)
      ],
    );
  }

  _buildCardRow(String heading, String text){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildHeading(heading),
        _buildColon(),
        _buildSideText(text)
      ],
    );
  }

  _buildText(String title, Color color) {
    return Padding(
      padding: EdgeInsets.all(5.0.dw),
      child: Text(
        title,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            fontSize: 14.dw,
            fontWeight: FontWeight.w600,
            color: color
        ),
      ),
    );
  }

  _buildHeading(String heading) {
    return SizedBox(
      width: 150.dw,
      child: _buildText(heading, AppColors.black),
    );
  }

  _buildColon() {
    return SizedBox(
      width: 50.dw,
      child: _buildText(":", AppColors.black),
    );
  }

  _buildSideText(String text) {
    return Expanded(child: _buildText(text, AppColors.black));
  }

  _buildElevatedButton(List<OrderHistoryModel> model, int index) {
    return Align(
      alignment: Alignment.center,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 5.dw),
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(context, CupertinoPageRoute(
                builder: (context) =>  OrderDetailsPage(orderId: model[index].orderNo,))).whenComplete(() => orderHistoryBloc.init(token, userId),
            );
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lightBlue,
              fixedSize: Size(175.dw, 50.dh)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "Details",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.dw,
                    color: AppColors.black
                ),
              ),
              Image.asset(
                "assets/images/right-arrow.png",
                scale: 20.dw,
              )
            ],
          ),
        ),
      ),
    );
  }
}
