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

import '../prefbox.dart';
import '../themes/app_colors.dart';

class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {

  late OrderService orderService;
  late OrderHistoryBloc orderHistoryBloc;

  final ScrollController _scrollController = ScrollController();


  @override
  void initState() {
    super.initState();
    orderService = Provider.of<OrderService>(context, listen: false);
    orderHistoryBloc = OrderHistoryBloc(orderService);
    orderHistoryBloc.init(token, userCode);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100) {
        orderHistoryBloc.loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    orderHistoryBloc.close();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey.shade200,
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
    return _buildCard(model);
  }

  ListView _buildCard(List<OrderHistoryModel> model) {
    return ListView.builder(
      controller: _scrollController,
      itemCount: model.length +
          (orderHistoryBloc.hasMoreData ? 1 : 0),
      itemBuilder: (context, index) {

        if (index == model.length) {
          return const Padding(
            padding: EdgeInsets.all(20),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        return Padding(
            padding: EdgeInsets.only(
              left: 10.dw,
              right: 10.dw,
              top: 10.dw,
            ),
            child: Card(
              margin: EdgeInsets.all(1.dw),
              color: AppColors.white,
              child: Padding(
                padding:  EdgeInsets.all(5.dw),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if(model[index].schemeflag == "Y")
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical:2.dw,horizontal: 10.dw),
                          decoration: BoxDecoration(
                              color: AppColors.green,
                              borderRadius: BorderRadius.circular(30.dw)
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("Scheme Applied  ",style: TextStyle(color: Colors.white
                                  ,fontSize: 12.dw,fontWeight: FontWeight.w500),),
                              Icon(Icons.check_circle,color: AppColors.white,size: 20.dw,)
                            ],
                          ),
                        ),),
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
            ),// Your existing card
        );
      },
    );
  }

  // ListView _buildCard(List<OrderHistoryModel> model){
  //   return ListView.builder(
  //     itemCount: model.length,
  //     shrinkWrap: true,
  //     physics: const ScrollPhysics(),
  //     itemBuilder: (BuildContext context, int index) {
  //       return Padding(
  //         padding: EdgeInsets.only(left: 10.dw, right: 10.dw,top: 10.dw),
  //         child: Container(
  //           decoration:BoxDecoration(
  //             borderRadius: BorderRadius.circular(5.dw),
  //             color: AppColors.blue
  //           ),
  //           child: Card(
  //             margin: EdgeInsets.all(1.dw),
  //             color: AppColors.white,
  //             child: Padding(
  //               padding:  EdgeInsets.all(5.dw),
  //               child: Column(
  //                 mainAxisAlignment: MainAxisAlignment.start,
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   if(model[index].schemeflag == "Y")
  //                     Align(
  //                       alignment: Alignment.center,
  //                       child: Container(
  //                       padding: EdgeInsets.symmetric(vertical:2.dw,horizontal: 10.dw),
  //                       decoration: BoxDecoration(
  //                           color: AppColors.green,
  //                           borderRadius: BorderRadius.circular(30.dw)
  //                       ),
  //                       child: Row(
  //                         mainAxisSize: MainAxisSize.min,
  //                         children: [
  //                           Text("Scheme Applied  ",style: TextStyle(color: Colors.white
  //                               ,fontSize: 12.dw,fontWeight: FontWeight.w500),),
  //                           Icon(Icons.check_circle,color: AppColors.white,size: 20.dw,)
  //                         ],
  //                       ),
  //                   ),),
  //                  _buildStatusRow(model,index),
  //                  _buildCardRow("Order id", model[index].orderNo),
  //                  _buildCardRow("Total Amount", model[index].totalAmount),
  //                  _buildCardRow("Distributor", model[index].custName),
  //                  _buildCardRow("Remark", ""),
  //                  _buildCardRow("Date", model[index].orderDate),
  //                   Divider(
  //                     height: 5.dh,
  //                     color: AppColors.black,
  //                   ),
  //                   _buildElevatedButton(model,index)
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  Row _buildStatusRow(List<OrderHistoryModel> model,int index){
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildText("Status", AppColors.black),

        Image.asset("assets/images/${model[index].orderStatus}.png", scale: 20.dw,)
      ],
    );
  }

  Row _buildCardRow(String heading, String text){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildHeading(heading),
        _buildColon(),
        _buildSideText(text)
      ],
    );
  }

  Padding _buildText(String title, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.0.dw,vertical: 3.dh),
      child: Text(
        title,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            fontSize: 13.dw,
            fontWeight: FontWeight.w500,
            color: color
        ),
      ),
    );
  }

  SizedBox _buildHeading(String heading) {
    return SizedBox(
      width: 120.dw,
      child: _buildText(heading, AppColors.black),
    );
  }

  SizedBox _buildColon() {
    return SizedBox(
      width: 50.dw,
      child: _buildText(":", AppColors.black),
    );
  }

  Expanded _buildSideText(String text) {
    return Expanded(child: _buildText(text, AppColors.black));
  }

  Align _buildElevatedButton(List<OrderHistoryModel> model, int index) {
    return Align(
      alignment: Alignment.center,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 5.dw),
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(context, CupertinoPageRoute(
                builder: (context) =>  OrderDetailsPage(orderId: model[index].orderNo,))).whenComplete(() => orderHistoryBloc.init(token, userCode),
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
