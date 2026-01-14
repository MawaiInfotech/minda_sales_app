import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/add_to_cart_bloc.dart';
import 'package:minda_sales/bloc/removewishlist_bloc.dart';
import 'package:minda_sales/bloc/wishlist_view_bloc.dart';
import 'package:minda_sales/model/wishlist_view_model.dart';
import 'package:minda_sales/pages/popup_details_page.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/services/wishlist_service.dart';
import 'package:minda_sales/state/wishlist_view_state.dart';
import 'package:minda_sales/state/wl_employee_list_state.dart';
import 'package:provider/provider.dart';

import '../bloc/scheme_list_bloc.dart';
import '../bloc/wl_employee_list_bloc.dart';
import '../model/scheme_list_model.dart';
import '../model/wl_employee_list_model.dart';
import '../prefbox.dart';
import '../state/scheme_list_state.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {

  final List<TextEditingController> _controllers = [];

  List<bool> checkedValue = [];

  late String _groupValue = "";


  String schemePartNo =  "";

  late ProductService productService;
  late WlEmployeeListBloc wlEmployeeListBloc;

  late WishlistService wishlistService;

  late WishlistViewBloc wishlistViewBloc;

  late AddToCartBloc addToCartBloc;

  var schemeIndex;

  late RemoveWishlistBloc removeWishlistBloc;

  late SchemeListBloc schemeListBloc;

  ValueNotifier<String> user = ValueNotifier("Select User");
  ValueNotifier<String> custCode = ValueNotifier("");

  @override
  void initState() {
    super.initState();
    productService = Provider.of<ProductService>(context, listen: false);
    wishlistService = Provider.of<WishlistService>(context, listen: false);
    wishlistViewBloc = WishlistViewBloc(wishlistService);
    userType == "E" ? null: wishlistViewBloc.init(userCode);
    removeWishlistBloc = RemoveWishlistBloc(wishlistService);
    wlEmployeeListBloc = WlEmployeeListBloc(wishlistService);
    wlEmployeeListBloc.init();
    addToCartBloc = AddToCartBloc(productService);
    schemeListBloc = SchemeListBloc(productService);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody()
    );
  }

  _buildBody() {
    return BlocConsumer<WishlistViewBloc, WishlistViewState>(
      bloc: wishlistViewBloc,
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

  Widget _buildLoading(List<WishlistViewModel> categoryModel) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<WishlistViewModel> model) {
    return Column(
      children: [
        userType == "E" ? _buildCartEmployeeListBody() : const SizedBox(),
        Expanded(
          child: ListView.builder(
            itemCount: model.length,
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int index) {
              _controllers.add(TextEditingController());
              checkedValue.add(false);
              return _buildCard(model, index);
            },
          ),
        ),
      ],
    );
  }


  _buildCartEmployeeListBody(){
    return BlocConsumer<WlEmployeeListBloc, WlEmployeeListState>(
      bloc: wlEmployeeListBloc,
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

  Widget _buildEmployeeLoading(List<WlEmployeeListModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget _buildEmployeeContent(List<WlEmployeeListModel> model){
    return InkWell(
      onTap: (){
        _buildUserListDialog(model);
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            color: AppColors.blue),
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ValueListenableBuilder<String>(
            valueListenable: user,
            builder: (context, value, child) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  user.value,
                  style: TextStyle(
                      color: (user.value ==
                          "Select User")
                          ? AppColors.grey.shade700
                          : AppColors.black),
                ),
                const Icon(Icons.arrow_drop_down)
              ],
            ),
          ),
        ),
      ),
    );
  }


  Future<void> _buildUserListDialog(List<WlEmployeeListModel> model) {
    final listNotifier = SearchableEmployeeListNotifier(model);
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            titlePadding: EdgeInsets.symmetric(horizontal: 20.dw,vertical: 5.dh),
            contentPadding: EdgeInsets.symmetric(horizontal: 20.dw,vertical: 5.dh),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Select or search Customer",
                    style:
                    TextStyle(fontSize: 18.dw, fontWeight: FontWeight.w500,color: AppColors.blue),
                  ),
                ),
                SizedBox(height: 10.dh,),
                TextFormField(
                  onChanged: listNotifier.filterBasedOn,
                  decoration:  InputDecoration(
                      contentPadding: EdgeInsets.all(5.dw),
                      hintText: "search here...",
                      hintStyle: TextStyle(fontSize: 14.dw),
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColors.black,
                        size: 22.dw,
                      ),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.grey.shade300,
                        ),
                        borderRadius: BorderRadius.circular(30.dw)
                    ),
                    focusedBorder:  OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey.shade300),
                        borderRadius: BorderRadius.circular(30.dw)

                    ),
                  ),
                )
              ],
            ) ,
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
            //    height: 200.dw,
                child:ValueListenableBuilder<List<WlEmployeeListModel>>(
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
                                    wishlistViewBloc.init(custCode.value);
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


  _buildCard(List<WishlistViewModel> model, int index) {
    return Container(
      padding: EdgeInsets.all(1.dw),
      margin: EdgeInsets.all(10.dw),
      width: ScreenSizeConfig.getFullWidth,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.dw),
         color: AppColors.red
      ),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.dw), color: AppColors.white),
        child: Card(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 5.dw),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildImageRow(model, index),
                    _buildProductDetailsColumn(model, index)
                  ],
                ),
                _buildCartButtonRow(model,index),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _buildImageRow(List<WishlistViewModel> model, int index) {
    return InkWell(
      onTap: (){
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) =>  PopupDetailsPage(partNo: model[index].partNo,custCode : userType == "E" ?custCode.value : userCode,)),
        );
      },
      child: SizedBox(
        width: 150.dw,
        height: 180.dw,
        child: Image.network(
          model[index].image,
          alignment: Alignment.center,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  _buildProductDetailsColumn(List<WishlistViewModel> model, int index) {
    return Expanded(
        flex: 3,
        child: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPartNumberRow(model, index),
              SizedBox(
                height: 10.dh,
              ),
              _buildDescriptionRow(model, index),
              SizedBox(
                height: 10.dh,
              ),
              _buildPriceRow(model, index),
              SizedBox(
                height: 10.dw,
              ),
              _buildItemQuantityRow(index),
              model[index].schemflag == "Y" ? _buildSchemes(model, index) : SizedBox(height: 10.dh,),
            ],
          ),
        ));
  }


  _buildCartButtonRow(List<WishlistViewModel> model,int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildRemoveButton(model,index),
        SizedBox(
          width: 10.dw,
        ),
        model[0].type != "LS" ?_buildAddToCartButton(model,index) : SizedBox()
      ],
    );
  }

  _buildRemoveButton(List<WishlistViewModel> model,int index) {
    return Expanded(
      child: ElevatedButton(
          onPressed: () {
            setState(() {
           _removeFromWishList(model, index);
            });
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.white,
              side: const BorderSide(color: AppColors.grey)),
          child: const Text("Remove",style: TextStyle(color: AppColors.black),)),
    );
  }

  _removeFromWishList(List<WishlistViewModel> wlModel,int index) async {
    final data = {
      "token" : token,
      "wish_id" :wlModel[index].id
    };
    await removeWishlistBloc.init(data);
    final state= removeWishlistBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: AppColors.white),)));
          wishlistViewBloc.init(userType == "E" ? custCode.value : userCode);
          wlEmployeeListBloc.init();
          if(wlModel.length == 1) {
            user.value = "Select User";
            custCode.value = "";
          }
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }


  _buildAddToCartButton(List<WishlistViewModel> model,int index){
    return Expanded(
      child: ElevatedButton(
          onPressed: ()  {
            if(_controllers[index].text.isEmpty){
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please Enter Quantity !", style: TextStyle(color: AppColors.white),)));
            }
            else if((int.parse(_controllers[index].text) % int.parse(model[index].moq)) == 0){
              _applyAddToCart(model,index);
            }
            else{
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Quantity should be multiple of moq ", style: TextStyle(color: AppColors.white),)));
            }
          },
          style:  ElevatedButton.styleFrom(
              backgroundColor: Colors.yellow.shade800,
              side: const BorderSide(color: AppColors.black,width: 0.5)
          ),
          child: const Text("Add To Cart",style: TextStyle(color: AppColors.black))),
    );
  }

  _applyAddToCart(List<WishlistViewModel> model,int index) async {
    String val = '';String  partNo = "";
    if(schemePartNo.isNotEmpty) {
      val = schemePartNo.split(" ")[0];
      partNo = schemePartNo.split(" ")[1];
    }
    final data = {
      "token": token,
      "user_id": userCode,
      "cust_code" : userType == "E" ? custCode.value : userCode,
      "product_code": model[index].partNo,
      "description": model[index].description,
      "quantity":_controllers[index].text,
      "rate": model[index].mainPrice,
      "moq": model[index].moq,
      "type" : "W",
      "wish_id" : model[index].id,
      "schemflag": (model[index].partNo == partNo) ? true : false,
      "schemeid":  (model[index].partNo == partNo) ? val : ""
    };
    await addToCartBloc.init(data);
    _controllers[index].clear();
    final state= addToCartBloc.state;
    state.maybeWhen(
        success: (cartModel, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: AppColors.white),)));
          wishlistViewBloc.init(userType == "E" ? custCode.value : userCode);
          if(model.length == 1) {
            user.value = "Select User";
            custCode.value = "";
            wlEmployeeListBloc.init();
          }
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }

  _buildPartNumberRow(List<WishlistViewModel> model, int index) {
    return Padding(
      padding: EdgeInsets.only(right: 20.0.dw),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitleText("Part Number"),
              _buildText(model[index].partNo)
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitleText("MOQ"),
              _buildText(model[index].moq),
            ],
          )
        ],
      ),
    );
  }

  _buildDescriptionRow(List<WishlistViewModel> model, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitleText("Description"),
        _buildText(model[index].description)
      ],
    );
  }


  _buildPriceRow(List<WishlistViewModel> model, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitleText("Billing Price"),
        _buildText("INR ${model[index].mainPrice} + GST(per piece)"),
      ],
    );
  }

  _buildTitleText(String text) {
    return Text(
      text,
      style: TextStyle(
          fontSize: 13.dw,
          color: AppColors.grey.shade700,
          fontWeight: FontWeight.w500),
    );
  }

  _buildText(String text) {
    return Text(
      text,
      style: TextStyle(
          fontSize: 14.dw, color: AppColors.black, fontWeight: FontWeight.w500),
    );
  }

  _buildItemQuantityRow(int index) {
    return Row(
      children: [
        _buildTitleText("QTY : "),
        SizedBox(
          width: 20.dw,
        ),
        _buildQtyTextField(index)
      ],
    );
  }

  _buildSchemes(List<WishlistViewModel> model, int index){
    return Column(
      children: [
        TextButton(
            onPressed: (){
              schemeListBloc.init(token, model[index].schemeid,model[index].partNo);
              _buildSchemeDialog(model, index);
            },
            style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size(50.dh, 35.dw),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                alignment: Alignment.centerLeft),
            child: Text("See our scheme in this product >>",style: TextStyle(color: AppColors.green,fontSize: 13.dw),)),

      ],
    );
  }

  _buildSchemeDialog(List<WishlistViewModel> model, int index) {
    schemeIndex = index;
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return  _buildSchemeListBody(model[index]);
      },
    );
  }

  _buildSchemeListBody(WishlistViewModel productListModel){
    return BlocConsumer<SchemeListBloc, SchemeListState>(
      bloc: schemeListBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildSchemeLoading,
            content:(content) => _buildSchemeContent(content,productListModel),
            success:(success) => _buildSchemeContent(success,productListModel),
            failed: (form, __) => _buildSchemeContent(form,productListModel));
      },
    );
  }

  Widget _buildSchemeLoading(List<SchemeListModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildSchemeContent(List<SchemeListModel> model,WishlistViewModel wishlistViewModel){
    return StatefulBuilder(
        builder: (context,StateSetter setState) {
          return AlertDialog(
            title: const Text(
              "Scheme",
              style: TextStyle(color: AppColors.blue),
            ),
            titlePadding:
            EdgeInsets.symmetric(vertical: 10.dw, horizontal: 20.dw),
            actionsPadding:
            EdgeInsets.symmetric(vertical: 10.dw, horizontal: 10.dw),
            contentPadding:
            EdgeInsets.symmetric(vertical: 0.dw, horizontal: 20.dw),
            content:  SizedBox(
                width: double.infinity,
                //height: 300,
                child:ListView.builder(
                    itemCount: model.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Radio(
                                groupValue: _groupValue,
                                onChanged: (value) => setState(() {
                                  _groupValue = value!;
                                  checkedValue[schemeIndex] = true;
                                  schemePartNo ="$value ${wishlistViewModel.partNo}";
                                }
                                ),
                                value: model[index].schemeid,
                              ),
                              Expanded(child: Text(model[index].remark,style: TextStyle(
                                  fontSize: 14.dw
                              ),),)
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.all(5.0.dw),
                            child: Divider(
                              height: 0.8.dw,
                              thickness: 1.dw,
                              color: AppColors.grey,
                            ),
                          )
                        ],
                      );
                    })
            ),
            actions: [
              TextButton(
                child: const Text("OK"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],

          );
        }
    );
  }


  _buildQtyTextField(int index) {
    return Expanded(
      child: SizedBox(
        height: 35.dw,
        child: TextField(
          style: TextStyle(fontSize: 14.dw),
          controller: _controllers[index],
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
              hintText: "Enter quantity",
              hintStyle: TextStyle(fontSize: 14.dw),
              enabledBorder: _border(),
              focusedBorder: _border(),
              contentPadding: EdgeInsets.symmetric(horizontal: 10.dw)),
        ),
      ),
    );
  }

  _border() => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.dh),
      borderSide: const BorderSide(color: AppColors.black));


}

class SearchableEmployeeListNotifier extends ValueNotifier<List<WlEmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
  }

  late List<WlEmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.customerName.toLowerCase().startsWith(query)).toList();
    }
    notifyListeners();
  }
}

