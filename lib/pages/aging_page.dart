import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/agging_pdf_bloc.dart';
import 'package:minda_sales/bloc/aging_bloc.dart';
import 'package:minda_sales/model/aging_model.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/state/aging_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../bloc/employee_list_bloc.dart';
import '../bloc/feedback_user_type_bloc.dart';
import '../bloc/outstanding_bloc.dart';
import '../bloc/pending_order_pdf_bloc.dart';
import '../model/employee_list_model.dart';
import '../model/feedback_user_type_model.dart';
import '../model/outstanding_model.dart';
import '../model/pending_order_pdf_model.dart';
import '../prefbox.dart';
import '../services/feedback_service.dart';
import '../services/homepage_service.dart';
import '../services/product_service.dart';
import '../state/employee_list_state.dart';
import '../state/feedback_user_type_state.dart';
import '../state/outstanding_state.dart';
import '../state/pending_order_pdf_state.dart';
import '../themes/app_colors.dart';
import '../widgets/app_top_bar.dart';

class AgingPage extends StatefulWidget {
  const AgingPage({super.key});

  @override
  State<AgingPage> createState() => _AgingPageState();
}

class _AgingPageState extends State<AgingPage> {

  ValueNotifier<String> userTypeName = ValueNotifier("Select User Type");
  ValueNotifier<String> userTypeCode = ValueNotifier("");
  ValueNotifier<String> user = ValueNotifier("Select User");
  ValueNotifier<String> custCode = ValueNotifier("");

  late FeedbackService feedbackService;
  late FeedbackUserTypeBloc feedbackUserTypeBloc;

  late EmployeeListBloc employeeListBloc;
  late HomePageService homePageService;
  late OrderService orderService;

  late AgingBloc agingBloc;

  late AggingPdfBloc aggingPdfBloc;

  @override
  void initState() {
    super.initState();
    final productService = Provider.of<ProductService>(context, listen: false);
    feedbackService = Provider.of<FeedbackService>(context, listen: false);
    homePageService = Provider.of<HomePageService>(context, listen: false);
    orderService = Provider.of<OrderService>(context, listen: false);
    aggingPdfBloc = AggingPdfBloc(orderService);
    feedbackUserTypeBloc = FeedbackUserTypeBloc(feedbackService);
    feedbackUserTypeBloc.init();
    employeeListBloc = EmployeeListBloc(productService);
    agingBloc = AgingBloc(homePageService); userType == "E"  ? null : custCode.value = userCode ;
    userType == "E" ? agingBloc.init(custCode.value) : agingBloc.init(userCode);
    aggingPdfBloc = AggingPdfBloc(orderService);
    aggingPdfBloc.init(userType == "E" ? custCode.value : userCode);

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar("Aging Data"),
      floatingActionButton: _buildFloatingButtonBody(),
      body: _buildBody(),
    );
  }


  _buildBody() {
    return BlocConsumer<AgingBloc, AgingState>(
      bloc: agingBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildPendingQtyLoading,
            content: _buildPendingQtyContent,
            success: _buildPendingQtyContent,
            failed: (form, __) => _buildPendingQtyContent(form));
      },
    );
  }

  Widget _buildPendingQtyLoading(List<AgingModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildPendingQtyContent(List<AgingModel> model) {
    return  SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          userType == "E" ? _buildUserTypeDropdown() : const SizedBox(),
          userType == "E" ? _buildEmployeeListBody() : const SizedBox(),
          _buildTableHeadingRow(),
          _buildPendingQtyList(model)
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
                                    agingBloc.init(custCode.value);
                                    aggingPdfBloc.init(custCode.value);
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


  Widget _buildTableHeadingRow() {
    return Container(
      color: AppColors.blue.shade50,
      padding: EdgeInsets.symmetric(vertical: 8.dh, horizontal: 4.dw),
      child: Row(
        children: [
          _buildHeaderCell("Firm", flex: 3),
          _buildHeaderCell("0-30", flex: 2),
          _buildHeaderCell("31-60", flex: 2),
          _buildHeaderCell("61-90", flex: 2),
          _buildHeaderCell("91-120", flex: 2),
          _buildHeaderCell("TOTAL OVERDUE ABOVE120 Days", flex: 3),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String label, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12.dw,
          color: AppColors.blue,
        ),
      ),
    );
  }

  Widget _buildPendingQtyList(List<AgingModel> model) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(top: 4.dh),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColors.white,
        ),
        child: ListView.separated(
          itemCount: model.length,
          separatorBuilder: (_, __) => Divider(height: 1, color: AppColors.grey.shade200),
          itemBuilder: (context, index) {
            final item = model[index];
            final isEven = index % 2 == 0;
            final bgColor = isEven ? AppColors.white : AppColors.grey.shade100;

            return Container(
              color: bgColor,
              padding: EdgeInsets.symmetric(vertical: 6.dh, horizontal: 4.dw),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDataCell(item.firm, flex: 3),
                  _buildDataCell(item.range_0_30, flex: 2),
                  _buildDataCell(item.range_31_60, flex: 2),
                  _buildDataCell(item.range_61_90, flex: 2),
                  _buildDataCell(item.range_91_120, flex: 2),
                  _buildDataCell(item.total, flex: 3, isTotal: true),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDataCell(String value, {required int flex, bool isTotal = false}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.dw),
        child: Text(
          value,
          style: TextStyle(
            fontSize: 11.dw,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
            color: AppColors.black,
          ),
        ),
      ),
    );
  }


  _buildFloatingButtonBody() {
    return BlocConsumer<AggingPdfBloc, PendingOrderPdfState>(
      bloc: aggingPdfBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildFloatingButtonLoading,
            content: _buildFloatingButtonContent,
            success: _buildFloatingButtonContent,
            failed: (form, __) => _buildFloatingButtonContent(form));
      },
    );
  }

  Widget _buildFloatingButtonLoading(PendingOrderPdfModel model) {
    return const Center();
  }

  Widget _buildFloatingButtonContent(PendingOrderPdfModel model) {
    return FloatingActionButton(
      onPressed: () async {
        final url = model.excel_path;
        if (await canLaunchUrl(Uri.parse(url))) {
          await launch(url);
        } else {
          throw 'Could not launch : $url';
        }
      },
      backgroundColor: Colors.green.shade300,
      child: Image.asset(
        "assets/images/download_xls.png",
        scale: 18.dw,
      ),
    );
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
          .where((e) => e.name.toLowerCase().contains(query)
          || e.mobileNo.toLowerCase().contains(query)
          || e.firmName.toLowerCase().contains(query),
      )
          .toList();
    }
    notifyListeners();
  }
}
