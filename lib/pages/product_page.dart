import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/add_to_cart_bloc.dart';
import 'package:minda_sales/bloc/addwishtlist_bloc.dart';
import 'package:minda_sales/bloc/cart_count_bloc.dart';
import 'package:minda_sales/bloc/product_list_bloc.dart';
import 'package:minda_sales/bloc/scheme_list_bloc.dart';
import 'package:minda_sales/model/cart_count_model.dart';
import 'package:minda_sales/model/scheme_list_model.dart';
import 'package:minda_sales/pages/cart_page.dart';
import 'package:minda_sales/pages/popup_details_page.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/services/wishlist_service.dart';
import 'package:minda_sales/state/cart_count_state.dart';
import 'package:minda_sales/state/product_list_state.dart';
import 'package:minda_sales/state/scheme_list_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:provider/provider.dart';
import '../model/product_list_model.dart';
import '../prefbox.dart';
import '../themes/app_colors.dart';

class ProductPage extends StatefulWidget {
  const ProductPage(this.category, this.subCategory, this.custCode, this.custType,this.flag, {super.key});

  final String category;
  final String subCategory;
  final String custCode;
  final String custType;
  final String flag;


  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final List<TextEditingController> _controllers = [];

  List<bool> isWishlisted = [];

  final scaffoldKey = GlobalKey<ScaffoldState>();

  late String _groupValue = "";

  String schemePartNo =  "";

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

  void onPressed(Map button) {
    setState(() {
      for (var element in buttonList) {
        element['active'] = false;
      }
      button['active'] = true;
    });
  }

  late ProductListBloc  productListBloc;

  late WishlistService wishlistService;

  late ProductService productService;

  late AddToCartBloc addToCartBloc;

  late AddWislistBloc addWislistBloc;

  late CartCountBloc cartCountBloc;

  late SchemeListBloc schemeListBloc;

  @override
  void initState() {
    super.initState();
    productService = Provider.of<ProductService>(context, listen: false);
    wishlistService = Provider.of<WishlistService>(context, listen: false);
    productListBloc = ProductListBloc(productService);
    addToCartBloc = AddToCartBloc(productService);
    addWislistBloc = AddWislistBloc(wishlistService);
    productListBloc.init(userType == "E" ? widget.custCode : userCode,widget.category, widget.subCategory, "");
    cartCountBloc = CartCountBloc(productService);
    cartCountBloc.init(widget.custCode);
    schemeListBloc = SchemeListBloc(productService);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.red,
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(color: AppColors.white),
          elevation: 0.dw,
          toolbarHeight: 60.dw,
          title: Text(
            "Products",
            style: TextStyle(color: AppColors.white, fontSize: 18.dw),
          ),
          actions: [
            (userType == "LS"  || widget.custType == "LS") ? Container() :InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CartPage(2)),
                );
              },
              child: Center(
                child: badges.Badge(
                    badgeStyle:
                    const badges.BadgeStyle(badgeColor: Colors.lightGreen),
                    badgeContent: _buildCountBody(),
                    child: const Icon(Icons.add_shopping_cart_outlined)),
              ),
            ),
            SizedBox(
              width: 20.dw,
            )
          ],
        ),
        body: _buildBody());
  }

  BlocConsumer<CartCountBloc, CartCountState> _buildCountBody() {
    return BlocConsumer<CartCountBloc, CartCountState>(
      bloc: cartCountBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildCartCountLoading,
            content: _buildCartCountContent,
            success: _buildCartCountContent,
            failed: (form, __) => _buildCartCountContent(form));
      },
    );
  }

  Widget _buildCartCountLoading(CartCountModel model) {
    return Text(
      model.data.toString(),
      style: TextStyle(color: AppColors.white, fontSize: 12.dw),
    );
  }

  Widget _buildCartCountContent(CartCountModel model) {
    return Text(
      model.data.toString(),
      style: TextStyle(color: AppColors.white, fontSize: 12.dw),
    );
  }

  BlocConsumer<ProductListBloc, ProductListState> _buildBody() {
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
        widget.category == "KEYS" ? _buildCategoryButton() : const SizedBox(),
        _buildSearchField(model, listNotifier),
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
            },
          ),
        ),
      ],
    );
  }

  SizedBox _buildCategoryButton() {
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
                        : AppColors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.dw),
                    )),
                onPressed: () {
                  onPressed(buttonList[index]);
                  if (index == 0) {
                    productListBloc.init(userType == "E" ? widget.custCode : userCode,widget.category, widget.subCategory, "");
                  }
                  if (index == 1) {
                    productListBloc.init(userType == "E" ? widget.custCode : userCode,widget.category, widget.subCategory, "2 WHEELER");
                  }
                  if (index == 2) {
                    productListBloc.init(userType == "E" ? widget.custCode : userCode,widget.category, widget.subCategory, "3 WHEELER");
                  }
                  if (index == 3) {
                    productListBloc.init(userType == "E" ? widget.custCode : userCode,widget.category, widget.subCategory, "4 WHEELER");
                  }
                  if (index == 4) {
                    productListBloc.init(userType == "E" ? widget.custCode : userCode,widget.category, widget.subCategory, "DOMESTIC");
                  }
                  if (index == 5) {
                    productListBloc.init(
                        userType == "E" ? widget.custCode : userCode,widget.category, widget.subCategory, "HCV LCV");
                  }
                  if (index == 6) {
                    productListBloc.init(
                        userType == "E" ? widget.custCode : userCode,widget.category, widget.subCategory, "EXCAVATORS");
                  }
                },
                child: Text(category[index])),
          );
        },
      ),
    );
  }

  Container _buildSearchField(
      List<ProductListModel> model, SearchableListNotifier listNotifier) {
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
      padding: EdgeInsets.all(1.dw),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw), color: AppColors.blue),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw), color: AppColors.white),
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

  Container _buildCard(List<ProductListModel> model, int index) {
    return Container(
      padding: EdgeInsets.all(1.5.dw),
      margin: EdgeInsets.all(10.dw),
      width: ScreenSizeConfig.getFullWidth,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.dw), color: AppColors.blue),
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
                widget.flag == "Home" ? const SizedBox() : _buildCartButtonRow(model, index),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InkWell _buildImageRow(List<ProductListModel> model, int index) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  PopupDetailsPage(partNo: model[index].partNo,custCode: widget.custCode)),
        );
      },
      child: SizedBox(
        width: 150.dw,
        height: 180.dw,
        child: Image.network(model[index].imagePath,
            alignment: Alignment.center,
            fit: BoxFit.fill, errorBuilder: (BuildContext context,
                Object exception, StackTrace? stackTrace) {
              return Image.asset(
                "assets/images/silcaman.jpg",
                scale: 4,
                fit: BoxFit.cover,
              );
            }),
      ),
    );
  }

  Expanded _buildProductDetailsColumn(List<ProductListModel> model, int index) {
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
              widget.custType == "LS" ? const SizedBox() : model[index].specialOffer.isNotEmpty ?_buildSpecialPriceRow(model, index) : SizedBox(),
              SizedBox(
                height: 10.dw,
              ),
              widget.custCode == "Home"
                  ? const SizedBox()
                  : _buildItemQuantityRow(index),
              model[index].schemflag == "Y"
                  ? _buildSchemes(model, index)
                  : SizedBox(
                height: 10.dh,
              ),
            ],
          ),
        ));
  }

  Row _buildCartButtonRow(List<ProductListModel> model, int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildWishlistButton(model, index),
        SizedBox(
          width: 10.dw,
        ),
       (widget.custType == "LS" || userType=="LS") ? Container() : _buildAddToCartButton(model, index)
      ],
    );
  }

  Expanded _buildWishlistButton(List<ProductListModel> model, int index) {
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
                isWishlisted[index] ? Icons.favorite :
                (model[index].wishlistStatus ? Icons.favorite : Icons.favorite_border),
                color: isWishlisted[index] ? AppColors.red : (model[index].wishlistStatus ? AppColors.red : AppColors.black),
                size: 20.dw,
              ),
              Text(
                isWishlisted[index]
                    ? " WISHLISTED"
                    : (model[index].wishlistStatus
                    ? " WISHLISTED" : " WISHLIST"),
                style: TextStyle(color: isWishlisted[index] ? AppColors.red : (model[index].wishlistStatus ? AppColors.red : AppColors.black),
                    fontSize: 14.dw),
              ),
            ],
          )),
    );
  }

  Future<void> _applyWishList(List<ProductListModel> model, int index) async {
    final data = {
      "token": token,
      "user_id": userCode,
      "cust_code": userType == "E" ? widget.custCode : userCode,
      "product_code": model[index].partNo
    };
    await addWislistBloc.init(data);
    final state = addWislistBloc.state;
    state.maybeWhen(
        success: (model, message) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(
                message!,
                style: const TextStyle(color: AppColors.white),
              )));
          setState(() {
            isWishlisted[index] = true;
          });
        },
        failed: (model, message) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: () {});
  }

  Expanded _buildAddToCartButton(List<ProductListModel> model, int index) {
    return Expanded(
      child: ElevatedButton(
          onPressed: () {
            if (_controllers[index].text.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text("Please Enter Quantity !",
                    style: TextStyle(color: AppColors.white),
                  )));
            } else if ((int.parse(_controllers[index].text) % int.parse(model[index].moq)) == 0) {
              _applyAddToCart(model, index);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text("Quantity should be multiple of moq ",
                    style: TextStyle(color: AppColors.white),
                  )));
            }
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.yellow.shade800,
              side: const BorderSide(color: AppColors.black, width: 0.5)),
          child: const Text(
            "Add To Cart",
            style: TextStyle(color: AppColors.black),
          )),
    );
  }

  Future<void> _applyAddToCart(List<ProductListModel> model, int index) async {
    String val = '';
    String  partNo = "";
    if(schemePartNo.isNotEmpty) {
      val = schemePartNo.split(" ")[0];
      partNo = schemePartNo.split(" ")[1];
    }
    final data = {
      "token": token,
      "user_id": userCode,
      "cust_code": userType == "E" ? widget.custCode : userCode,
      "product_code": model[index].partNo,
      "description": model[index].description,
      "quantity": _controllers[index].text,
      "rate":  widget.custType == "LS" ? model[index].mainPrice : model[index].specialOffer.isNotEmpty ? model[index].specialOffer : model[index].mainPrice,
      "moq": model[index].moq,
      "type": "",
      "wish_id": "",
      "schemflag": (model[index].partNo == partNo) ? true : false,
      "schemeid":  (model[index].partNo == partNo) ? val : ""
    };

    await addToCartBloc.init(data);
    _controllers[index].clear();
    final state = addToCartBloc.state;
    state.maybeWhen(
        success: (model, message) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              behavior: SnackBarBehavior.floating,
              // margin: EdgeInsets.only(bottom: 100.0),
              content: Text(
                message!,
                style: const TextStyle(color: AppColors.white),
              )));
          cartCountBloc.init(widget.custCode);
          schemePartNo = "";
          _groupValue = "";
        },
        failed: (model, message) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppColors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0.dw),
              ),
              padding: EdgeInsets.all(20.dw),
              margin:
              EdgeInsets.only(bottom: 100.0.dw, left: 20.dw, right: 20.dw),
              content: Text(
                message,
                style: const TextStyle(color: AppColors.white),
              )));
        },
        orElse: () {});
  }

  Padding _buildPartNumberRow(List<ProductListModel> model, int index) {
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

  Column _buildDescriptionRow(List<ProductListModel> model, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitleText("Description"),
        _buildText(model[index].description)
      ],
    );
  }

  Column _buildSchemes(List<ProductListModel> model, int index) {
    return Column(
      children: [
        TextButton(
            onPressed: () {
              schemeListBloc.init(token, model[index].schemeid,model[index].partNo);
              _buildSchemeDialog(model, index);
            },
            style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size(50.dh, 35.dw),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                alignment: Alignment.centerLeft),
            child: Text(
              "See our scheme in this product >>",
              style: TextStyle(color: AppColors.green, fontSize: 13.dw),
            ),
        ),
      ],
    );
  }

  Future<dynamic> _buildSchemeDialog(List<ProductListModel> model, int index) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return  _buildSchemeListBody(model[index]);
      },
    );
  }

  BlocConsumer<SchemeListBloc, SchemeListState> _buildSchemeListBody(ProductListModel productListModel){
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

  Widget  _buildSchemeContent(List<SchemeListModel> model,ProductListModel productListModel){
    return StatefulBuilder(
        builder: (context,StateSetter setState) {
          return AlertDialog(
            title: const Text(
              "Scheme",
              style: TextStyle(color: AppColors.blue),
            ),
            titlePadding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 20.dw),
            actionsPadding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 10.dw),
            contentPadding: EdgeInsets.symmetric(vertical: 0.dw, horizontal: 20.dw),
            content:  SizedBox(
                width: 300,
               // height: 400,
                child:ListView.builder(
                    itemCount: model.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Radio(
                                  groupValue: _groupValue,
                                  onChanged: (value) => setState(() {
                                    _groupValue = value!;
                                    schemePartNo ="$value ${productListModel.partNo}";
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
                        ),
                      );
                    })
            ),
            actions: [
              TextButton(
                child: const Text("Ok"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],

          );
        }
    );
  }



  Column _buildPriceRow(List<ProductListModel> model, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitleText("Billing Price"),
        _buildText("INR ${model[index].mainPrice} + GST(per piece)"),
      ],
    );
  }

  Column _buildSpecialPriceRow(List<ProductListModel> model, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitleText("Special Price"),
        _buildText("INR ${model[index].specialOffer} + GST(per piece)"),
      ],
    );
  }



  Text _buildTitleText(String text) {
    return Text(
      text,
      style: TextStyle(
          fontSize: 13.dw,
          color: AppColors.grey.shade700,
          fontWeight: FontWeight.w500),
    );
  }

  Text _buildText(String text) {
    return Text(
      text,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
          fontSize: 14.dw, color: AppColors.black, fontWeight: FontWeight.w500
      ),
    );
  }

  Row _buildItemQuantityRow(int index) {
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

  Expanded _buildQtyTextField(int index) {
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

  OutlineInputBorder _border() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.dh),
    borderSide: const BorderSide(color: AppColors.black),
  );
}

class SearchableListNotifier extends ValueNotifier<List<ProductListModel>> {
  SearchableListNotifier(super.value) {
    initialValue = value;
  }

  late List<ProductListModel> initialValue;

  void filterBasedOn(String query) {
    final lowerCaseQuery = query.toLowerCase(); // Normalize query to lowercase
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) {
        final partNoLower = e.partNo.toLowerCase();
        final descriptionLower = e.description.toLowerCase();
        final modelNo = e.model.toLowerCase();
        return partNoLower.contains(lowerCaseQuery) ||
            descriptionLower.contains(lowerCaseQuery) ||
            modelNo.contains(lowerCaseQuery);
      }).toList();
    }
    notifyListeners();
  }
}

