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
import 'package:provider/provider.dart';

import '../model/order_details_list_model.dart';
import '../prefbox.dart';
import '../themes/app_colors.dart';

class OrderDetailsPage extends StatefulWidget {
  const OrderDetailsPage({super.key, required this.orderId});

  final String orderId;

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  late OrderService orderService;
  late LoginService loginService;
  late OrderDetailsBloc orderDetailsBloc;

  final hasLoadedDataNotifier = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    orderService = Provider.of<OrderService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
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
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(OrderDetailsModel model) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.red,
        automaticallyImplyLeading: true,
        iconTheme: IconThemeData(color: AppColors.white, size: 25.dw),
        elevation: 1.dw,
        toolbarHeight: 60.dw,
        title: Text(
          "Order Details",
          style: TextStyle(color: AppColors.white, fontSize: 18.dw),
        ),
        actions: [
          model.orderStatus == "Pending"
              ? IconButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        CupertinoPageRoute(
                            builder: (context) => EditOrderPage(
                                  token: token,
                                  orderId: widget.orderId,
                                ))).whenComplete(
                        () => orderDetailsBloc.init(token, widget.orderId));
                  },
                  icon: const Icon(Icons.edit))
              : Center(
                  child: Padding(
                    padding: EdgeInsets.only(right: 10.dw),
                    child: Text(
                      model.orderStatus,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(model),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildContainer(model),
            _buildListCard(model.data),
          ],
        ),
      ),
    );
  }

  _buildContainer(OrderDetailsModel model) {
    return Container(
      padding: EdgeInsets.all(10.dw),
      margin: EdgeInsets.all(10.dw),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.dw)),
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
              Expanded(child: _buildHeaderCardText(model.name)),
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
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.dw), color: AppColors.blue),
          child: Card(
            margin: EdgeInsets.all(1.dw),
            color: AppColors.grey.shade100,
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
                      ],
                    ),
                    model[index].schm_type == "Y"
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              _buildHeadingText("Discount"),
                              _buildText(model[index].discount)
                            ],
                          )
                        : const SizedBox(),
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
                model[index].schm_type == "Y"
                    ? _buildOfferApplyText()
                    : const SizedBox(),
                model[index].schemeRemark.isNotEmpty ? _buildSchemeRemarkText(model, index) : const SizedBox(),
              ],
            ),
          ),
        );
      },
    );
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

  _buildOfferApplyText() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.dw, vertical: 5.dh),
      child: Row(
        children: [
          Text(
            "Scheme Applied ",
            style: TextStyle(color: AppColors.green, fontSize: 14.dw),
          ),
          Icon(
            Icons.check_circle,
            color: AppColors.green,
            size: 20.dw,
          )
        ],
      ),
    );
  }

  _buildSchemeRemarkText(List<OrderDetailsListModel> model, int index){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.dw, vertical: 5.dh),
      child: Text(model[index].schemeRemark , style:  TextStyle(color: Colors.blueAccent,fontSize: 13.dw,fontWeight: FontWeight.bold),),
    );
  }

  _buildText(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0.dw, vertical: 4.dw),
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

  _buildBottomBar(OrderDetailsModel model) {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          RichText(
            text: TextSpan(
              children: <TextSpan>[
                TextSpan(
                    text: "Total Price :  ₹ ",
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                        fontSize: 16.dw),
                ),
                TextSpan(
                    text: model.totalAmount.toString(),
                    style: TextStyle(
                        color: AppColors.black,
                        fontSize: 17.dw,
                        fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          Text(
            "*Excluding GST",
            style: TextStyle(color: AppColors.red, fontSize: 12.dw),
          ),
          RichText(
            text: TextSpan(
              children: <TextSpan>[
                TextSpan(
                    text: "Disclaimer",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.red,
                        fontSize: 12.dw)),
                TextSpan(
                    text:
                        ' : Prices & the availability of products are subject to change at the time of Invoicing. Management reserves the right to accept and execute any order.',
                    style: TextStyle(color: AppColors.red, fontSize: 12.dw)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
