import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:provider/provider.dart';

import '../bloc/employee_list_bloc.dart';
import '../bloc/feedback_user_type_bloc.dart';
import '../bloc/outstanding_bloc.dart';
import '../model/employee_list_model.dart';
import '../model/feedback_user_type_model.dart';
import '../model/outstanding_model.dart';
import '../prefbox.dart';
import '../services/feedback_service.dart';
import '../services/homepage_service.dart';
import '../services/product_service.dart';
import '../state/employee_list_state.dart';
import '../state/feedback_user_type_state.dart';
import '../state/outstanding_state.dart';
import '../themes/app_colors.dart';
import '../widgets/app_top_bar.dart';

class OutstandingPage extends StatefulWidget {
  const OutstandingPage({super.key});

  @override
  State<OutstandingPage> createState() => _OutstandingPageState();
}

class _OutstandingPageState extends State<OutstandingPage> {

  ValueNotifier<String> userTypeName = ValueNotifier("Select User Type");
  ValueNotifier<String> userTypeCode = ValueNotifier("");
  ValueNotifier<String> user = ValueNotifier("Select User");
  ValueNotifier<String> custCode = ValueNotifier("");

  late FeedbackService feedbackService;
  late FeedbackUserTypeBloc feedbackUserTypeBloc;

  late EmployeeListBloc employeeListBloc;
  late HomePageService homePageService;

  late OutstandingBloc outstandingBloc;

  @override
  void initState() {
    super.initState();
    final productService = Provider.of<ProductService>(context, listen: false);
    feedbackService = Provider.of<FeedbackService>(context, listen: false);
    homePageService = Provider.of<HomePageService>(context, listen: false);
    feedbackUserTypeBloc = FeedbackUserTypeBloc(feedbackService);
    feedbackUserTypeBloc.init();
    employeeListBloc = EmployeeListBloc(productService);
    outstandingBloc = OutstandingBloc(homePageService);
    userType == "E"  ? null : custCode.value = userCode ;
    userType == "E" ? null: outstandingBloc.init(custCode.value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar("Outstanding Data"),
      body: _buildBody(),
    );
  }

  _buildBody(){
    return  SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          userType == "E" ? _buildUserTypeDropdown() : const SizedBox(),
          userType == "E" ? _buildEmployeeListBody() : const SizedBox(),
          ValueListenableBuilder<String>(
            valueListenable: custCode,
            builder: (context, value, child) {
              if (value.isNotEmpty) {
                return _buildOutstandingBody();
              } else {
                return const SizedBox();
              }
            },
          ),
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
                                    outstandingBloc.init(custCode.value);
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

  _buildOutstandingBody(){
    return BlocConsumer<OutstandingBloc, OutstandingState>(
      bloc: outstandingBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildDialogLoading,
            content: _buildDialogContent,
            success: _buildDialogContent,
            failed: (form, __) => _buildDialogContent(form));
      },
    );
  }

  Widget _buildDialogLoading(OutstandingModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildDialogContent(OutstandingModel model) {
    Color statusColor = model.status_t == "G" ? AppColors.green.shade700 : AppColors.red;

    return Padding(
      padding: EdgeInsets.all(16.dw),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.dw),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.dw),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16.dw)),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: Colors.white, size: 24.dw),
                  SizedBox(width: 8.dw),
                  Text(
                    "ALERT!",
                    style: TextStyle(
                      fontSize: 18.dw,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // Body
            Padding(
              padding: EdgeInsets.all(16.dw),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Image
                  // Expanded(
                  //   flex: 1,
                  //   child: Image.asset("assets/images/silcaman.png", height: 100.dw),
                  // ),
                  // SizedBox(width: 12.dw),

                  // Right Table & Content
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dear Business Partner,",
                          style: TextStyle(
                            fontSize: 16.dw,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 12.dw),
                        _buildDataTable(model),
                        SizedBox(height: 16.dw),
                        Align(
                          alignment: Alignment.centerRight,
                          child: _buildDialogButton(model),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }




  Widget _buildDataTable(OutstandingModel model) {
    TextStyle labelStyle = TextStyle(fontSize: 13.dw, fontWeight: FontWeight.w600);
    TextStyle valueStyle = TextStyle(fontSize: 14.dw, color: AppColors.black,fontWeight: FontWeight.bold);

    return Table(
      columnWidths: const {
        0: IntrinsicColumnWidth(),
        1: FlexColumnWidth(),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        _buildTableRow("Total Outstanding as on Date", model.date, labelStyle, valueStyle),
        _buildTableRow("Total Overdue more than 90 Days", model.outstanding, labelStyle, valueStyle),
        _buildTableRow("Current Month Invoice value", model.invoice, labelStyle, valueStyle),
        _buildTableRow("Available Credit Limit ", model.avl_limit, labelStyle, valueStyle),
      ],
    );
  }

  Widget _buildDialogButton(OutstandingModel model) {
    Color bgColor = model.status_t == "G" ? AppColors.green.shade700 : AppColors.red;
    return ElevatedButton.icon(
      onPressed: () {
        Navigator.pop(context);
      },
      icon: Icon(Icons.check_circle_outline, size: 18.dw),
      label: Text("OK", style: TextStyle(fontSize: 14.dw)),
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        padding: EdgeInsets.symmetric(horizontal: 20.dw, vertical: 10.dw),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.dw),
        ),
      ),
    );
  }


  TableRow _buildTableRow(String label, String value, TextStyle labelStyle, TextStyle valueStyle) {
    return TableRow(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 6.dw),
          child: Text("$label: ", style: labelStyle),
        ),
      //  SizedBox(width: 20,),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 6.dw),
          child: Text(value, style: valueStyle),
        ),
      ],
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
