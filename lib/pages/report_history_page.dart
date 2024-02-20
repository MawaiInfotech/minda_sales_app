import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/bloc/report_employee_list_bloc.dart';
import 'package:minda_sales/model/report_employee_list_model.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/report_employee_list_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class ReportHistoryPage extends StatefulWidget {
  const ReportHistoryPage({super.key});

  @override
  State<ReportHistoryPage> createState() => _ReportHistoryPageState();
}

class _ReportHistoryPageState extends State<ReportHistoryPage> {

  TextEditingController startDateInput = TextEditingController();
  TextEditingController endDateInput = TextEditingController();

  ValueNotifier<String> user = ValueNotifier("Select User");
  ValueNotifier<String> custCode = ValueNotifier("");

  late LocationService locationService;

  late LoginService loginService;

  late ReportEmployeeListBloc reportEmployeeListBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    locationService = Provider.of<LocationService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
    reportEmployeeListBloc = ReportEmployeeListBloc(locationService, loginService);
    reportEmployeeListBloc.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      body: _buildBody(),
    );
  }

  _buildBody(){
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeadingText("Report History"),
          _buildEmployeeListBody(),
          _buildDateInputRow(),
          _buildReportHistoryList()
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
    return BlocConsumer<ReportEmployeeListBloc, ReportEmployeeListState>(
      bloc: reportEmployeeListBloc,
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

  Widget _buildEmployeeLoading(List<ReportEmployeeListModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildEmployeeContent(List<ReportEmployeeListModel> model){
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

  Future<void> _buildUserListDialog(List<ReportEmployeeListModel> model) {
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
                child:ValueListenableBuilder<List<ReportEmployeeListModel>>(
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
                                    user.value = list[index].empName;
                                    custCode.value = list[index].empCode;
                                    Navigator.pop(context);
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(list[index].empName,style: TextStyle(fontSize: 15.dw),),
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

  _buildReportHistoryList(){
    return ListView.builder(
      itemCount: 5,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 10.dw),
          child: Card(
            color: AppColors.grey.shade100,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStatusRow(),
                _buildCardRow("Date", "01-Dec-2023 14:51:01"),
                _buildCardRow("Ticket No.", "6361FE5431185"),
                _buildCardRow("Customer", "Test Firm"),
                _buildCardRow("Mobile", "9001529900"),
                _buildCardRow("Type", "Marketing Activity"),
                _buildCardRow("Remark", "Test"),
                _buildCardRow("Market/Route", "Amritsar"),
                _buildCardRow("Location", "4, Queens Road, Crystal Chowk, INA Colony, Amritsar, Punjab 143001, India"),
                _buildImageRow("Image")
              ],
            ),
          ),
        );
      },
    );
  }

  _buildCardRow(String heading, String text){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [_buildHeading(heading), _buildColon(), _buildSideText(text)],
    );
  }

  _buildStatusRow(){
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildHeading("Status"),
        Image.asset("assets/images/pending.png", scale: 14.dw,)
      ],
    );
  }

  _buildImageRow(String heading){
    return Row(
      children: [
        _buildHeading(heading),
        _buildImage()
      ],
    );
  }

  _buildImage(){
    return Row(

      children: [
        Image.asset("assets/images/mindaIcon.png",height: 60.dw,width: 50.dw,),
        SizedBox(width: 50.dw,),
        Image.asset("assets/images/mindaIcon.png",height: 60.dw,width: 50.dw,),

      ],
    );
  }

  _buildText(String title, Color color) {
    return Padding(
      padding: EdgeInsets.all(3.0.dw),
      child: Text(
        title,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            fontSize: 14.dw, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }

  _buildText1(String title, Color color) {
    return Padding(
      padding: EdgeInsets.all(3.0.dw),
      child: Text(
        title,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            fontSize: 13.dw,color: color),
      ),
    );
  }

  _buildHeading(String heading) {
    return SizedBox(
      width: 120.dw,
      child: _buildText(heading, Colors.orange),
    );

  }

  _buildColon() {
    return SizedBox(
      width: 20.dw,
      child: _buildText(":", AppColors.black),
    );
  }

  _buildSideText(String text) {
    return Expanded(child: _buildText1(text, AppColors.black));
  }



  _buildStartDateContainer(String hintText, TextEditingController controller){
    return  Flexible(
      child: TextFormField(
        cursorColor: AppColors.black,
        controller: controller,
        decoration: InputDecoration(
            contentPadding: EdgeInsets.all(10.dw),
            hintText: hintText,
            fillColor: AppColors.white,
            suffixIcon: const Icon(
              Icons.calendar_month,
            ),
            filled: true,
            border: _border(),
            enabledBorder: _border(),
            focusedBorder: _border()),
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
    );
  }

  _buildEndDateContainer(String hintText, TextEditingController controller){
    return  Flexible(
      child: TextFormField(
        cursorColor: AppColors.black,
        controller: controller,
        decoration: InputDecoration(
            contentPadding: EdgeInsets.all(10.dw),
            hintText: hintText,
            fillColor: AppColors.white,
            suffixIcon: const Icon(
              Icons.calendar_month,
            ),
            filled: true,
            border: _border(),
            enabledBorder: _border(),
            focusedBorder: _border()),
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
    );
  }


  _border() => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.dh),
      borderSide: const BorderSide(color: AppColors.black));
}

class SearchableEmployeeListNotifier extends ValueNotifier<List<ReportEmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
    print("INITIAL VALUE WAS $value");
  }

  late List<ReportEmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.empName.toLowerCase().startsWith(query)).toList();
    }
    notifyListeners();
  }
}