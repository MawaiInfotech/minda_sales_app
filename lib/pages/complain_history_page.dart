import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/bloc/complain_employee_list_bloc.dart';
import 'package:minda_sales/bloc/complain_history_bloc.dart';
import 'package:minda_sales/model/complain_employee_list_model.dart';
import 'package:minda_sales/model/complain_history_model.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/state/complain_employee_list_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../routes/app_routes.dart';
import '../services/login_service.dart';
import '../state/complain_history_state.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class ComplainHistoryPage extends StatefulWidget {
  const ComplainHistoryPage({super.key});

  @override
  State<ComplainHistoryPage> createState() => _ComplainHistoryPageState();
}

class _ComplainHistoryPageState extends State<ComplainHistoryPage> {

  List statusName = ["ALL", "PENDING", "RESOLVED", "REJECTED", "CLOSED"];

  late String statusValue;

  TextEditingController startDateInput = TextEditingController();
  TextEditingController endDateInput = TextEditingController();

  ValueNotifier<String> user = ValueNotifier("Select User");
  ValueNotifier<String> custCode = ValueNotifier("");

  late FeedbackService feedbackService;

  late LoginService loginService;

  late ComplainEmployeeListBloc complainEmployeeListBloc;
  
  late ComplainHistoryBloc complainHistoryBloc;

  int selectedOption = 1;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
     feedbackService = Provider.of<FeedbackService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
    complainEmployeeListBloc = ComplainEmployeeListBloc(feedbackService, loginService);
    complainEmployeeListBloc.init();
    complainHistoryBloc = ComplainHistoryBloc(feedbackService, loginService);
    complainHistoryBloc.init("", "", "", "");
    statusValue = "ALL";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      bottomNavigationBar: _buildBottomBar(),
      body: _buildBody(),
    );
  }
  _buildBody() {
    return BlocConsumer<ComplainHistoryBloc, ComplainHistoryState>(
      bloc: complainHistoryBloc,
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

  Widget _buildLoading(List<ComplainHistoryModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<ComplainHistoryModel> model){
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeadingText("Complain History"),
          _buildEmployeeListBody(),
          _buildDateInputRow(),
          _buildStatusContainer()
        ],
      ),
    );
  }


  _buildHeadingText(String title){
    return Container(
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
    );
  }

  _buildEmployeeListBody(){
    return BlocConsumer<ComplainEmployeeListBloc, ComplainEmployeeListState>(
      bloc: complainEmployeeListBloc,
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

  Widget _buildEmployeeLoading(List<ComplainEmployeeListModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildEmployeeContent(List<ComplainEmployeeListModel> model){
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

  Future<void> _buildUserListDialog(List<ComplainEmployeeListModel> model) {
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
                  "Select or search User",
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
                child:ValueListenableBuilder<List<ComplainEmployeeListModel>>(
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
                                 //   reportHistoryBloc.init(custCode.value, startDateInput.text, endDateInput.text);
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

  _buildDateInputRow(){
    return Padding(
      padding:  EdgeInsets.all(10.dw),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStartDateContainer("From Date", startDateInput),
          SizedBox(width: 20.dw,),
          _buildEndDateContainer("To Date", endDateInput),
        ],
      ),
    );
  }

  _buildStartDateContainer(String hintText, TextEditingController controller){
    return  Expanded(
      child: Container(
        width: ScreenSizeConfig.getFullWidth,

        padding: EdgeInsets.all(1.5.dw),
        decoration:BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [
                  AppColors.blue,
                  AppColors.orangeShade300
                ])),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            color: AppColors.white
          ),
          child: TextFormField(
            cursorColor: AppColors.black,
            controller: controller,
            style: TextStyle(fontSize: 14.dw),
            decoration: InputDecoration(
               // contentPadding: EdgeInsets.all(8.dw),
                hintText: hintText,
                hintStyle: TextStyle(
                  fontSize: 14.dw
                ),
                border: InputBorder.none,
                suffixIcon:  Icon(
                  Icons.calendar_month,
                  size: 22.dw,
                ),
                filled: true,
            ),
                readOnly: true,
            onTap: () async {
              DateTime? pickedDate = await showDatePicker(
                context: context, initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime
                    .now(), //DateTime.now() - not to allow to choose after today.
              );
              if (pickedDate != null) {
                //  print(pickedDate);  pickedDate output format => 2021-03-10 00:00:00.000
                String formattedDate =
                DateFormat('yyyy-MM-dd').format(pickedDate);
                //  print(formattedDate); //formatted date output using intl package =>  2021-03-16

                setState(() {
                  startDateInput.text =
                      formattedDate; //set output date to TextField value.
                });
              } else {
                // print("Date is not selected");
              }
            },
          ),
        ),
      ),
    );
  }

  _buildEndDateContainer(String hintText, TextEditingController controller){
    return  Expanded(
      child: Container(
        width: ScreenSizeConfig.getFullWidth,

        padding: EdgeInsets.all(1.5.dw),
        decoration:BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [
                  AppColors.blue,
                  AppColors.orangeShade300
                ])),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            color: AppColors.white
          ),
          child: TextFormField(
            cursorColor: AppColors.black,
            controller: controller,
            style: TextStyle(
              fontSize: 14.dw
            ),
            decoration: InputDecoration(

                hintText: hintText,
              hintStyle: TextStyle(
                  fontSize: 14.dw
              ),
                border: InputBorder.none,
                suffixIcon:  Icon(
                  Icons.calendar_month,
                  size: 22.dw,
                ),
                filled: true,
               ),
            readOnly: true,
            onTap: () async {
              DateTime? pickedDate = await showDatePicker(
                context: context, initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime
                    .now(), //DateTime.now() - not to allow to choose after today.
              );
              if (pickedDate != null) {
                //  print(pickedDate);  pickedDate output format => 2021-03-10 00:00:00.000
                String formattedDate =
                DateFormat('yyyy-MM-dd').format(pickedDate);
                //  print(formattedDate); //formatted date output using intl package =>  2021-03-16

                setState(() {
                  endDateInput.text =
                      formattedDate; //set output date to TextField value.
                });
              } else {
                // print("Date is not selected");
              }
            },
          ),
        ),
      ),
    );
  }

  Widget  _buildStatusContainer(){
    return InkWell(
      onTap: (){
        _buildStatusListDialog();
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ValueListenableBuilder<String>(
                valueListenable: user,
                builder: (context, value, child) => Text(
                  statusValue,
                  style: const TextStyle(
                      color:  AppColors.black),
                ),
              ),
              Icon(Icons.arrow_drop_down)
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _buildStatusListDialog() {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            // actionsPadding: EdgeInsets.all(5.dw),
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            // contentPadding: EdgeInsets.all(10.dw),

            content: ListView.builder(
                itemCount: statusName.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            statusValue = statusName[index];
                          });
                          Navigator.pop(context);
                          //   reportHistoryBloc.init(custCode.value, startDateInput.text, endDateInput.text);
                        },
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(5.0.dw),
                          child: Text(statusName[index],style: TextStyle(fontSize: 15.dw),),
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
                }),


          );
        });
  }

  _buildBottomBar(){
    return Container(
      height: 80.dh,
      padding: EdgeInsets.all(10.dw),
      child: ElevatedButton(
      onPressed: () {
        Navigator.pushNamed(context, AppRoutes.complainPage);
    },
      child: const Center(child: Text("Add Complain")),
    ),);
  }

}

class SearchableEmployeeListNotifier extends ValueNotifier<List<ComplainEmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
    print("INITIAL VALUE WAS $value");
  }

  late List<ComplainEmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.name.toLowerCase().startsWith(query)).toList();
    }
    notifyListeners();
  }
}