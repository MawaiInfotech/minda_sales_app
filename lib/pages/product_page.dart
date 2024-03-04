

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/add_to_cart_bloc.dart';
import 'package:minda_sales/bloc/addwishtlist_bloc.dart';
import 'package:minda_sales/bloc/employee_list_bloc.dart';
import 'package:minda_sales/bloc/product_list_bloc.dart';
import 'package:minda_sales/model/employee_list_model.dart';
import 'package:minda_sales/pages/popup_details_page.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/services/wishlist_service.dart';
import 'package:minda_sales/state/employee_list_state.dart';
import 'package:minda_sales/state/product_list_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';
import '../model/product_list_model.dart';
import '../services/login_service.dart';
import '../themes/app_colors.dart';

class ProductPage extends StatefulWidget {
  ProductPage(this.category, this.subCategory, {super.key});

  String category;
  String subCategory;

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final List<TextEditingController> _controllers = [];

  List<bool> isWishlisted = [];

  final scaffoldKey = GlobalKey<ScaffoldState>();


  List category = [
    "All",
    "2 Wheeler",
    "3 Wheeler",
    "4 Wheeler",
    "DOMESTIC",
    "HCV LCV",
    "EXCAVATORS",
  ];

  List<Map> buttonList = [
    {
      'label': 'button1',
      'active': true,
    },
    {
      'label': 'button2',
      'active': false,
    },
    {
      'label': 'button3',
      'active': false,
    },
    {
      'label': 'button4',
      'active': false,
    },
    {
      'label': 'button5',
      'active': false,
    },
    {
      'label': 'button6',
      'active': false,
    },
    {
      'label': 'button7',
      'active': false,
    },
  ];

  ValueNotifier<String> user = ValueNotifier("Select User");
  ValueNotifier<String> custCode = ValueNotifier("");

  void onPressed(Map button) {
    setState(() {
      for (var element in buttonList) {
        element['active'] = false;
      }
      button['active'] = true;
    });
  }

  late ProductListBloc productListBloc;

  late WishlistService wishlistService;

  late ProductService productService;

  late AddToCartBloc addToCartBloc;

  late EmployeeListBloc employeeListBloc;

  late AddWislistBloc addWislistBloc;

  var token;
  var userId;
  var userType;

  @override
  void initState() {
    super.initState();
    productService = Provider.of<ProductService>(context, listen: false);
    wishlistService = Provider.of<WishlistService>(context, listen: false);
    final loginService = Provider.of<LoginService>(context, listen: false);
    token = loginService.getCurrentUser!.token!;
    userId = loginService.getCurrentUser!.userId!;
    userType = loginService.getCurrentUser!.userType!;
    productListBloc = ProductListBloc(productService,loginService);
    addToCartBloc = AddToCartBloc(productService);
    addWislistBloc = AddWislistBloc(wishlistService);
    productListBloc.init( widget.category, widget.subCategory, "");
    employeeListBloc = EmployeeListBloc(productService);
    employeeListBloc.init(token, userId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:  AppBar(
          backgroundColor: AppColors.lightGrey,
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(color: AppColors.black),
          centerTitle: true,
          elevation: 0.dw,
          toolbarHeight: 80.dw,
          title: Image.asset(
            "assets/images/mindaIcon.png",
            scale: 7.dw,
          ),
          actions: [
            IconButton(onPressed: (){}, icon: Icon(Icons.favorite_border,size: 30.dw,)),
            Image.asset("assets/images/cart.png",height: 30.dw,width:30,),
            SizedBox(width: 10.dw,)
          ],
        ),
        body: _buildBody());
  }

  _buildBody() {
    return BlocConsumer<ProductListBloc, ProductListState>(
      bloc: productListBloc,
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

  Widget _buildLoading(List<ProductListModel> categoryModel) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<ProductListModel> model) {
    final listNotifier = SearchableListNotifier(model);
    return Column(
      children: [
        _buildBoldHeadingText("Products"),
        _buildCategoryButton(),
        userType == "E" ? _buildEmployeeListBody() : const SizedBox(),
        _buildSearchField(model,listNotifier),
        Expanded(
          child: ValueListenableBuilder<List<ProductListModel>>(
              valueListenable: listNotifier,
              builder: (context, list, widget) {
                return ListView.builder(
                  itemCount: list.length,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    _controllers.add(TextEditingController());
                    isWishlisted.add(false);
                    return _buildCard(list, index);
                  },
                );
              }),
        ),
      ],
    );
  }

  _buildBoldHeadingText(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw,),
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [AppColors.blue, AppColors.orangeShade300])),
        child: Padding(
          padding: EdgeInsets.all(8.0.dw),
          child: Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
          ),
        ),
      ),
    );
  }

  _buildCategoryButton() {
    return SizedBox(
      height: 60.dw,
      child: ListView.builder(
        itemCount: category.length,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 10.0.dw, horizontal: 5.dw),
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: buttonList[index]['active']
                        ? AppColors.blue
                        : Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.dw),
                    )),
                onPressed: () {
                  onPressed(buttonList[index]);
                  if (index == 0) {
                    productListBloc.init(
                         widget.category, widget.subCategory, "");
                  }
                  if (index == 1) {
                    productListBloc.init(widget.category,
                        widget.subCategory, "2 WHEELER");
                  }
                  if (index == 2) {
                    productListBloc.init(widget.category,
                        widget.subCategory, "3 WHEELER");
                  }
                  if (index == 3) {
                    productListBloc.init( widget.category,
                        widget.subCategory, "4 WHEELER");
                  }
                  if (index == 4) {
                    productListBloc.init(widget.category,
                        widget.subCategory, "DOMESTIC");
                  }
                  if (index == 5) {
                    productListBloc.init(widget.category,
                        widget.subCategory, "HCV LCV");
                  }
                  if (index == 6) {
                    productListBloc.init( widget.category,
                        widget.subCategory, "EXCAVATORS");
                  }
                },
                child: Text(category[index])),
          );
        },
      ),
    );
  }

  _buildSearchField(List<ProductListModel> model, SearchableListNotifier listNotifier) {
    return Container(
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
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          color: AppColors.white
        ),
        child: TextField(
          style: TextStyle(fontSize: 14.dw),
          onChanged: listNotifier.filterBasedOn,
          decoration: InputDecoration(
            hintText: "Search Product",
            border: InputBorder.none,
            hintStyle: TextStyle(fontSize: 14.dw),
            prefixIcon: Icon(
              Icons.search,
              color: AppColors.black,
              size: 20.dw,
            ),
          ),
        ),
      ),
    );
  }

  _buildEmployeeListBody(){
    return BlocConsumer<EmployeeListBloc, EmployeeListState>(
      bloc: employeeListBloc,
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

  Widget _buildEmployeeLoading(List<EmployeeListModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

 Widget  _buildEmployeeContent(List<EmployeeListModel> model){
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
                      ? AppColors.grey
                      : AppColors.black),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _buildUserListDialog(List<EmployeeListModel> model) {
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
                child:ValueListenableBuilder<List<EmployeeListModel>>(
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
                                    user.value = list[index].name;
                                    custCode.value = list[index].custCode;
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(list[index].name,style: TextStyle(fontSize: 15.dw),),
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

  _buildCard(List<ProductListModel> model, int index) {
    return Container(
      padding: EdgeInsets.all(1.5.dw),
      margin: EdgeInsets.all(10.dw),
      width: ScreenSizeConfig.getFullWidth,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.dw),
          gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [AppColors.blue, AppColors.orangeShade300])),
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

  _buildImageRow(List<ProductListModel> model, int index) {
    return InkWell(
      onTap: (){
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) =>  PopupDetailsPage(partNo: model[index].partNo)),
        );
      },
      child: SizedBox(
        width: 150.dw,
        height: 180.dw,
        child: Image.network(
          model[index].imagePath,
          alignment: Alignment.center,
          fit: BoxFit.cover,
          //   height: 200.dw,
        ),
      ),
    );
  }

  _buildProductDetailsColumn(List<ProductListModel> model, int index) {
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
              // _buildMoqRow(model,index),
              // SizedBox(height: 10.dw,),
              _buildPriceRow(model, index),
              SizedBox(
                height: 10.dw,
              ),
              _buildItemQuantityRow(index),
              SizedBox(
                height: 10.dh,
              ),
            ],
          ),
        ));
  }


  _buildCartButtonRow(List<ProductListModel> model,int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildWishlistButton(model,index),
        SizedBox(
          width: 10.dw,
        ),
        _buildAddToCartButton(model,index)
      ],
    );
  }

  _buildWishlistButton(List<ProductListModel> model,int index) {
    return Expanded(
      child: ElevatedButton(
          onPressed: () {
            _applyWishList(model, index);
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.white,
              side: const BorderSide(color: AppColors.grey)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isWishlisted[index] ? Icons.favorite :(model[index].wishlistStatus? Icons.favorite :Icons.favorite_border),
                color: isWishlisted[index] ? AppColors.red : (model[index].wishlistStatus ? AppColors.red : AppColors.black),
                size: 20.dw,
              ),
              Text(
                isWishlisted[index] ?" WISHLISTED" : (model[index].wishlistStatus ? " WISHLISTED" : " WISHLIST"),
                style: TextStyle(color:isWishlisted[index] ? AppColors.red : (model[index].wishlistStatus ? AppColors.red : AppColors.black), fontSize: 14.dw),
              ),
            ],
          )),
    );
  }

  _applyWishList(List<ProductListModel> model,int index) async {
    final data = {
      "token" : token,
      "user_id" : userId,
      "cust_code" : userType == "E" ? custCode.value : userId,
      "product_code" : model[index].partNo
    };
    await addWislistBloc.init(data);
    final state= addWislistBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
          setState(() {
            isWishlisted[index] = true;
          });
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }

  _buildAddToCartButton(List<ProductListModel> model,int index){
      return Expanded(
        child: ElevatedButton(
            onPressed: ()  {
              if(_controllers[index].text.isEmpty){
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please Enter Quantity !", style: TextStyle(color: Colors.white),)));

              }
              else if((int.parse(_controllers[index].text) % int.parse(model[index].moq)) == 0){
                _applyAddToCart(model,index);
              }
              else{
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Quantity should be multiple of moq ", style: TextStyle(color: Colors.white),)));
              }


            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            child: const Text("Add To Cart")),
      );
  }

  _applyAddToCart(List<ProductListModel> model,int index) async {
    final data = {
      "token": token,
      "user_id": userId,
      "cust_code" : userType == "E" ? custCode.value : userId,
      "product_code": model[index].partNo,
      "description": model[index].description,
      "quantity":_controllers[index].text,
      "rate": model[index].mainPrice,
      "moq": model[index].moq,
      "type" : "",
      "wish_id" : ""
    };
    await addToCartBloc.init(data);
    _controllers[index].clear();
    final state= addToCartBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }

  _buildPartNumberRow(List<ProductListModel> model, int index) {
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

  _buildDescriptionRow(List<ProductListModel> model, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitleText("Description"),
        _buildText(model[index].description)
      ],
    );
  }


  _buildPriceRow(List<ProductListModel> model, int index) {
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
          color: Colors.grey.shade700,
          fontWeight: FontWeight.w500),
    );
  }

  _buildText(String text) {
    return Text(
      text,
      style: TextStyle(fontSize: 14.dw, color: AppColors.black, fontWeight: FontWeight.w500),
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

class SearchableListNotifier extends ValueNotifier<List<ProductListModel>> {
  SearchableListNotifier(super.value) {
    initialValue = value;
    // print("INITIAL VALUE WAS $value");
  }

  late List<ProductListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.partNo.toLowerCase().startsWith(query)
          || e.description.toLowerCase().startsWith(query))
          .toList();
    }
    notifyListeners();
  }
}

class SearchableEmployeeListNotifier extends ValueNotifier<List<EmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
    print("INITIAL VALUE WAS $value");
  }

  late List<EmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.name.toLowerCase().startsWith(query)).toList();
    }
    notifyListeners();
  }
}

