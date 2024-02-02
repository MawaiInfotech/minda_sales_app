import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/category_bloc.dart';
import 'package:minda_sales/bloc/sub_category_bloc.dart';
import 'package:minda_sales/model/category_model.dart';
import 'package:minda_sales/model/sub_category_model.dart';
import 'package:minda_sales/pages/product_page.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/category_state.dart';
import 'package:minda_sales/state/sub_category_state.dart';
import 'package:provider/provider.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class ProductCategoryPage extends StatefulWidget {
  const ProductCategoryPage({super.key});

  @override
  State<ProductCategoryPage> createState() => _ProductCategoryPageState();
}

class _ProductCategoryPageState extends State<ProductCategoryPage> {
  late CategoryBloc categoryBloc;

  late SubCategoryBloc subCategoryBloc;

  late BuildContext mainContext;

  late String token;

  var category;
  var userId;

  @override
  void initState() {
    super.initState();
    final productService = Provider.of<ProductService>(context, listen: false);
    final loginService = Provider.of<LoginService>(context, listen: false);
    token = loginService.getCurrentUser!.token!;
    userId = loginService.getCurrentUser!.userId!;
    subCategoryBloc = SubCategoryBloc(productService);
    categoryBloc = CategoryBloc(productService);
    categoryBloc.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<CategoryBloc, CategoryState>(
      bloc: categoryBloc,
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

  Widget _buildLoading(List<CategoryModel> categoryModel) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<CategoryModel> categoryModel) {
    final listNotifier = SearchableListNotifier(categoryModel);
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeadingText("Category"),
          _buildSearchField(categoryModel,listNotifier),
          _buildGrid(categoryModel,listNotifier)
        ],
      ),
    );
  }

  _buildHeadingText(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw, horizontal: 8.dw),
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

  _buildSearchField(List<CategoryModel> model, SearchableListNotifier listNotifier) {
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
            borderRadius: BorderRadius.circular(10.dw), color: AppColors.white),
        child: TextField(
          style: TextStyle(fontSize: 14.dw),
          onChanged: listNotifier.filterBasedOn,
          decoration: InputDecoration(
            hintText: "Search Category",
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

  _buildGrid(List<CategoryModel> categoryModel,SearchableListNotifier listNotifier) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(10.0.dw),
        child: ValueListenableBuilder<List<CategoryModel>>(
            valueListenable: listNotifier,
            builder: (context, list, widget) {
              return GridView.builder(
                  shrinkWrap: true,
                  itemCount: list.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 22.dw,
                    childAspectRatio: 7.dh / 8.dw,
                    crossAxisSpacing: 20.dw,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    return InkWell(
                      onTap: () {
                        if(list[index].meaning == "ALL"){
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ProductPage(
                                      list[index].meaning,
                                    "ALL",
                                  )));
                        }
                        else {
                          category = list[index].meaning;
                          subCategoryBloc.init(
                              token,userId ,list[index].controlCode);
                          _buildShowDialog(context);
                        }
                        //Navigator.pushNamed(context, AppRoutes.productDetailPage);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.dw),
                            gradient: LinearGradient(
                                begin: Alignment.bottomLeft,
                                end: Alignment.topRight,
                                colors: [
                                  AppColors.blue,
                                  AppColors.orangeShade300
                                ])),
                        child: Card(
                          margin: EdgeInsets.all(2.dw),
                          color: AppColors.white,
                          elevation: 20.dw,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.dw)),
                          child: Column(
                            children: [
                              Expanded(
                                  child: Center(
                                      child: Image.network(
                                list[index].image,
                                fit: BoxFit.cover,
                                scale: 8.dw,
                              ))),
                              Padding(
                                padding: EdgeInsets.all(10.0.dw),
                                child: Text(
                                  list[index].meaning,
                                  maxLines: 2,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.black,
                                      fontSize: 14.dw),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  });
            }),
      ),
    );
  }

  _buildShowDialog(BuildContext oldContext) {
    setState(() {
      mainContext = oldContext;
    });
    return showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(
              builder: (BuildContext oldContext, StateSetter setState) {
            return _buildSubProductBody();
          });
        });
  }

  _buildSubProductBody() {
    return BlocConsumer<SubCategoryBloc, SubCategoryState>(
      bloc: subCategoryBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildSubContentLoading,
            content: _buildSubProductContent,
            success: _buildSubProductContent,
            failed: (form, __) => _buildSubProductContent(form));
      },
    );
  }

  Widget _buildSubContentLoading(List<SubCategoryModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildSubProductContent(List<SubCategoryModel> model) {
    return AlertDialog(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      title: const Text(
        "Select the product",
      ),
      content: SizedBox(
          width: ScreenSizeConfig.getFullWidth,
          child: ListView.builder(
              itemCount: model.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                        // Navigator.pushNamed(context, AppRoutes.productDetailPage);
                        Navigator.push(
                            mainContext,
                            MaterialPageRoute(
                                builder: (oldContext) => ProductPage(
                                      category,
                                      model[index].meaning,
                                    )));
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(8.0.dw),
                      //  color: index % 2 == 0 ? Colors.blue.shade50 : AppColors.white,
                        child: Text(model[index].meaning,style: TextStyle(
                          fontSize: 15.dw
                        ),),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0.dw),
                      child: Divider(
                        height: 0.8.dh,
                        thickness: 1.dw,
                        color: AppColors.grey,
                      ),
                    )
                  ],
                );
              })),
    );
  }
}

class SearchableListNotifier extends ValueNotifier<List<CategoryModel>> {
  SearchableListNotifier(super.value) {
    initialValue = value;
    // print("INITIAL VALUE WAS $value");
  }

  late List<CategoryModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue
          .where((e) => e.meaning.toLowerCase().startsWith(query))
          .toList();
    }
    notifyListeners();
  }
}
