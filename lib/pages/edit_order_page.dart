import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/update_order_item_bloc.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../bloc/order_details_bloc.dart';
import '../model/order_details_list_model.dart';
import '../model/order_details_model.dart';
import '../services/order_service.dart';
import '../state/order_details_state.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class EditOrderPage extends StatefulWidget {
   EditOrderPage({super.key, required this.token, required this.orderId});

  String token;
  String orderId;

  @override
  State<EditOrderPage> createState() => _EditOrderPageState();
}

class _EditOrderPageState extends State<EditOrderPage> {

  List partNumber = <String>["CO1557PKA","CO1557PKB","CO1557PKC","CO1557PKD","CO1557PKE",];

  final List<TextEditingController> _controllers = [];

  late OrderService orderService;

  late OrderDetailsBloc orderDetailsBloc;

  late UpdateOrderItemBloc updateOrderItemBloc;

  @override
  void initState() {
    super.initState();
    orderService = Provider.of<OrderService>(context, listen: false);
    orderDetailsBloc = OrderDetailsBloc(orderService);
    orderDetailsBloc.init(widget.token, widget.orderId);
    updateOrderItemBloc = UpdateOrderItemBloc(orderService);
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

  Widget _buildContent(OrderDetailsModel model){
    return   Scaffold(
      appBar: const AppTopBar(),
      bottomNavigationBar: _bottomNavContainer(model),
      body: Column(
        children: [
          _buildHeadingMainText("Edit Order"),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: model.data.length,
              itemBuilder: (BuildContext context, int index) {
                _controllers.add(TextEditingController());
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
          padding: EdgeInsets.all(8.0.dw),
          child: Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
          ),
        ),
      ),
    );
  }

  _buildProductDetailsCard(List<OrderDetailsListModel> model, int index){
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
        //  color: AppColors.grey.shade200,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 5.dw),
          child: Column(
            //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
              _buildButtonRow(model,index)
            ],
          ),
        ),
      ),
    );
  }

  _buildImageRow(List<OrderDetailsListModel> model, int index) {
    return SizedBox(
      width: 100.dw,
      height: 100.dw,
      child: Image.network(
        model[index].imagePath,
        alignment: Alignment.center,
        fit: BoxFit.cover,
        //   height: 200.dw,
      ),
    );
  }

  _buildDetailsColumn(List<OrderDetailsListModel> model,int index){
    return Expanded(
      child: Column(
        children: [
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Part No")),
                Expanded(flex:4,child: _buildText(model[index].productCode))

              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("For")),
                Expanded(flex:4,child: _buildText(model[index].description))
              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("MOQ")),
                Expanded(flex:4,child: _buildText(model[index].moq))
              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Billing Price")),
                Expanded(flex:4,child: _buildText("INR ${model[index].amount} +GST(per piece)"))
              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.0.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Set Qty")),
                Expanded(flex:4,child: _buildQtyTextField(index))
              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(bottom: 6.dw),
            child: Row(
              children: [
                Expanded(flex:2,child: _buildTitleText("Piece")),
                Expanded(flex:4,child: _buildText(model[index].quantity))
              ],
            ),
          ),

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

  _buildButtonRow(List<OrderDetailsListModel> model,int index){
    return Row(
      children: [
      //  _buildRemoveButton(model,index),
        // SizedBox(width: 20.dw,),
        _buildUpdateButton(model,index)
      ],
    );
  }

  _buildRemoveButton(List<OrderDetailsListModel> model,int index) {
    return Expanded(
      child: ElevatedButton(
          onPressed: () {
           removeItem(model, index);
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.white,
              side: const BorderSide(color: AppColors.grey)
          ),
          child:  Center(child: Text(" REMOVE ",style: TextStyle(color: AppColors.black,fontSize: 14.dw),))),
    );
  }

  removeItem(List<OrderDetailsListModel> model,int index) async{
    await updateOrderItemBloc.init(widget.token, model[index].lineId, "D", _controllers[index].text);
    final state= updateOrderItemBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
          orderDetailsBloc.init(widget.token, widget.orderId);
          _controllers[index].clear();
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });

  }

  _buildUpdateButton(List<OrderDetailsListModel> model,int index) {
    return Expanded(
      child: ElevatedButton(
          onPressed: () {
            if(_controllers[index].text.isEmpty){
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please Enter Quantity !", style: TextStyle(color: Colors.white),)));

            }
            else if((int.parse(_controllers[index].text) % int.parse(model[index].moq)) == 0){
              updateItem(model, index);
            }
            else{
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Quantity should be multiple of moq ", style: TextStyle(color: Colors.white),)));
            }

          },
          style: ElevatedButton.styleFrom(
            elevation: 02,
              backgroundColor: Colors.orange,
             // side: const BorderSide(color: AppColors.grey)
          ),
          child:  Center(child: Text(" UPDATE",style: TextStyle(color: AppColors.white,fontSize: 15.dw,fontWeight: FontWeight.w500),))),
    );
  }

  updateItem(List<OrderDetailsListModel> model,int index) async{
    await updateOrderItemBloc.init(widget.token, model[index].lineId, "U", _controllers[index].text);
    final state= updateOrderItemBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
          orderDetailsBloc.init(widget.token, widget.orderId);
          _controllers[index].clear();
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });

  }



  _bottomNavContainer(OrderDetailsModel model){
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
               Text(model.totalAmount.toString(),style: const TextStyle(fontWeight: FontWeight.w500),),
            ],),
          Align(alignment:Alignment.centerRight,child: Text("*Excluding GST",style: TextStyle(color: AppColors.red,fontSize: 12.dw),)),
          RichText(
            text:   TextSpan(

              children: <TextSpan>[
                TextSpan(text: "Disclaimer"
                    ,style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.red,fontSize: 13.dw)),
                TextSpan(text: ' : Prices & the availability of products are subject to change at the time of Invoicing. Management reserves the right to accept and exicute any order.',
                  style: TextStyle(color: AppColors.red,fontSize: 12.dw),
                ),

              ],
            ),
          ),
          // ElevatedButton(
          //     onPressed: (){},
          //     child: const Center(child: Text("Proceed",)))
        ],
      ),
    );
  }

  _buildQtyTextField(int index){
    return SizedBox(
      height: 35.dw,
      child: TextField(
        style: TextStyle(fontSize: 12.dw),
        controller: _controllers[index],
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
            hintText: "Enter quantity",
            hintStyle: TextStyle(
                fontSize: 12.dw
            ),
            enabledBorder: _border(),
            focusedBorder: _border(),
            contentPadding: EdgeInsets.symmetric(horizontal:10.dw)
        ),
      ),
    );
  }

  _border() => OutlineInputBorder(
      borderRadius: BorderRadius.circular(5.dh),
      borderSide: const BorderSide(color: AppColors.black));

}
