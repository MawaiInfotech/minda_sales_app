import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/category_bloc.dart';
import 'package:minda_sales/bloc/sub_category_bloc.dart';
import 'package:minda_sales/model/category_model.dart';
import 'package:minda_sales/model/sub_category_model.dart';
import 'package:minda_sales/pages/product_page.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/category_state.dart';
import 'package:minda_sales/state/sub_category_state.dart';
import 'package:provider/provider.dart';

import '../bloc/employee_list_bloc.dart';
import '../bloc/feedback_user_type_bloc.dart';
import '../model/employee_list_model.dart';
import '../model/feedback_user_type_model.dart';
import '../prefbox.dart';
import '../services/feedback_service.dart';
import '../state/employee_list_state.dart';
import '../state/feedback_user_type_state.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class ProductCategoryPage extends StatefulWidget {
  const ProductCategoryPage({super.key});

  @override
  State<ProductCategoryPage> createState() => _ProductCategoryPageState();
}

class _ProductCategoryPageState extends State<ProductCategoryPage> {
  ValueNotifier<String> userTypeName = ValueNotifier("Select User Type");
  ValueNotifier<String> userTypeCode = ValueNotifier("");
  ValueNotifier<String> user = ValueNotifier("Select User");
  ValueNotifier<String> custCode = ValueNotifier("");

  late CategoryBloc categoryBloc;
  late FeedbackService feedbackService;
  late FeedbackUserTypeBloc feedbackUserTypeBloc;


  late SubCategoryBloc subCategoryBloc;

  late EmployeeListBloc employeeListBloc;

  late BuildContext mainContext;


  var category;

  @override
  void initState() {
    super.initState();
    final productService = Provider.of<ProductService>(context, listen: false);
    feedbackService = Provider.of<FeedbackService>(context, listen: false);
    subCategoryBloc = SubCategoryBloc(productService);
    categoryBloc = CategoryBloc(productService);
    categoryBloc.init();
    feedbackUserTypeBloc = FeedbackUserTypeBloc(feedbackService);
    feedbackUserTypeBloc.init();
    employeeListBloc = EmployeeListBloc(productService);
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
          userType == "E" ? _buildUserTypeDropdown() : const SizedBox(),
          userType == "E" ? _buildEmployeeListBody() : const SizedBox(),
          _buildSearchField(categoryModel, listNotifier),
          _buildGrid(categoryModel, listNotifier)
        ],
      ),
    );
  }

  /// Build User Type List Dialog

  _buildUserTypeDropdown() {
    return InkWell(
      onTap: () {
        _buildUserTypeListDialog();
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw), color: AppColors.blue),
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ValueListenableBuilder<String>(
            valueListenable: userTypeName,
            builder: (context, value, child) => Text(
              userTypeName.value,
              style: TextStyle(
                  color: (userTypeName.value == "Select User Type")
                      ? AppColors.grey
                      : AppColors.black),
            ),
          ),
        ),
      ),
    );
  }

  _buildUserTypeListDialog() {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Text(
              "Select User Type",
              style: TextStyle(fontSize: 20.dw, fontWeight: FontWeight.w500),
            ),
            content: _buildUserTypeDropdownBody(),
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

  _buildUserTypeDropdownBody() {
    return BlocConsumer<FeedbackUserTypeBloc, FeedbackUserTypeState>(
      bloc: feedbackUserTypeBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildUserTypeLoading,
            content: _buildUserTypeContent,
            success: _buildUserTypeContent,
            failed: (form, __) => _buildUserTypeContent(form));
      },
    );
  }

  Widget _buildUserTypeLoading(List<FeedbackUserTypeModel> model) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildUserTypeContent(List<FeedbackUserTypeModel> model) {
    return SizedBox(
      width: ScreenSizeConfig.getFullWidth,
      // height: 160.dw,
      child: ListView.builder(
        itemCount: model.length - 1, // Exclude the first item
        shrinkWrap: true,
        itemBuilder: (context, index) {
          int actualIndex = index + 1; // Adjust index to skip the first item
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  userTypeName.value = model[actualIndex].name;
                  userTypeCode.value = model[actualIndex].code;
                  user.value = "Select User";
                  custCode.value = "";
                  employeeListBloc.init(userTypeCode.value);
                  Navigator.pop(context);
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(5.0.dw),
                  child: Text(
                    model[actualIndex].name,
                    style: TextStyle(fontSize: 15.dw),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(5.0.dw),
                child: Divider(
                  height: 0.8.dh,
                  thickness: 1.dw,
                  color: AppColors.grey,
                ),
              ),
            ],
          );
        },
      ),
    );
  }



  _buildEmployeeListBody() {
    return BlocConsumer<EmployeeListBloc, EmployeeListState>(
      bloc: employeeListBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildEmployeeLoading,
            content: _buildEmployeeContent,
            success: _buildEmployeeContent,
            failed: (form, __) => _buildEmployeeContent(form));
      },
    );
  }

  Widget _buildEmployeeLoading(List<EmployeeListModel> model) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildEmployeeContent(List<EmployeeListModel> model) {
    return InkWell(
      onTap: () {
        _buildUserListDialog(model);
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          color: AppColors.blue
        ),
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ValueListenableBuilder<String>(
                valueListenable: user,
                builder: (context, value, child) => Text(
                  user.value,
                  style: TextStyle(
                      color: (user.value == "Select User")
                          ? AppColors.grey.shade700
                          : AppColors.black),
                ),
              ),
              const Icon(Icons.arrow_drop_down)
            ],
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
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(10),
              ),
            ),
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
                  decoration: InputDecoration(
                    hintText: "search here...",
                    contentPadding: EdgeInsets.all(5.dw),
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
                        borderRadius: BorderRadius.circular(30.dw)),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey.shade300),
                        borderRadius: BorderRadius.circular(30.dw)),
                  ),
                )
              ],
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
              //  height: 200.dw,
                child: ValueListenableBuilder<List<EmployeeListModel>>(
                    valueListenable: listNotifier,
                    builder: (context, list, widget) {
                      return ListView.builder(
                          itemCount: list.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    user.value = userTypeCode.value == "LS" ? list[index].name : list[index].firmName;
                                    custCode.value = list[index].custCode;
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(
                                      "${userTypeCode.value == 'LS' ? list[index].name : list[index].firmName} - ${list[index].mobileNo}",
                                      style: TextStyle(fontSize: 15.dw),
                                    ),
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
                    })),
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

  _buildSearchField(
      List<CategoryModel> model, SearchableListNotifier listNotifier) {
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.symmetric(horizontal: 10.dw, vertical: 5.dh),
      padding: EdgeInsets.all(1.dw),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.dw),
       color: AppColors.blue
      ),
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

  _buildGrid(
      List<CategoryModel> categoryModel, SearchableListNotifier listNotifier) {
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
                        if (custCode.value.isNotEmpty || userType != "E") {
                          if (list[index].controlCode == "CD05") {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductPage(
                                    "ALL",
                                    "ALL",
                                    userType == "E" ? custCode.value : userCode,
                                    userType == "E" ?userTypeCode.value : userType
                                ),
                              ),
                            );
                          } else {
                            category = list[index].meaning;
                            subCategoryBloc.init(
                                token, userCode, list[index].controlCode);
                            _buildShowDialog(context);
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                      Text("Please select customer first")));
                        }
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                           borderRadius: BorderRadius.only(

                             bottomLeft: Radius.circular(5),
                             bottomRight: Radius.circular(5),
                           ),
                          color: AppColors.blue
                          ),
                        child: Card(
                          margin: EdgeInsets.all(1.dw),
                          color: AppColors.white,
                          elevation: 10.dw,
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(

                                bottomLeft: Radius.circular(5),
                                bottomRight: Radius.circular(5),
                              )
                          ),
                          child: Column(
                            children: [
                              Expanded(
                                child: Center(
                                  child: Image.network(list[index].image,
                                      fit: BoxFit.fill,
                                      width: double.infinity,
                                      height: double.infinity,
                                      errorBuilder: (BuildContext context,
                                          Object exception,
                                          StackTrace? stackTrace) {
                                    return Image.asset(
                                      "assets/images/silcaman.jpg",
                                      fit: BoxFit.fill,
                                    );
                                  }),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.all(10.0.dw),
                                child: Text(
                                  list[index].meaning,
                                  maxLines: 2,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.blue,
                                      fontSize: 15.dw),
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
                        Navigator.push(
                          mainContext,
                          MaterialPageRoute(
                            builder: (oldContext) => ProductPage(
                                category, model[index].meaning, custCode.value,userTypeCode.value),
                          ),
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(8.0.dw),
                        child: Text(
                          model[index].meaning,
                          style: TextStyle(fontSize: 15.dw),
                        ),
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
  }

  late List<CategoryModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.meaning.toLowerCase().startsWith(query)).toList();
    }
    notifyListeners();
  }
}

class SearchableEmployeeListNotifier
    extends ValueNotifier<List<EmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
  }

  late List<EmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue
          .where((e) => e.name.toLowerCase().startsWith(query)
          || e.mobileNo.toLowerCase().startsWith(query)
          || e.firmName.toLowerCase().startsWith(query),
      )
          .toList();
    }
    notifyListeners();
  }
}
