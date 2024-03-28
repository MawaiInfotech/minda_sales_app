import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/bloc/report_employee_list_bloc.dart';
import 'package:minda_sales/bloc/report_history_bloc.dart';
import 'package:minda_sales/model/report_employee_list_model.dart';
import 'package:minda_sales/model/report_history_model.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/report_history_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../bloc/location_employee_list_bloc.dart';
import '../bloc/remark_type_bloc.dart';
import '../model/employee_list_model.dart';
import '../model/remark_type_model.dart';
import '../state/employee_list_state.dart';
import '../state/remark_type_state.dart';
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

  ValueNotifier<String> user = ValueNotifier("Select Customer");
  ValueNotifier<String> custCode = ValueNotifier("");
  ValueNotifier<String> remarkType = ValueNotifier("ALL");

  late LocationService locationService;

  late LoginService loginService;

  late ReportEmployeeListBloc reportEmployeeListBloc;

  late ReportHistoryBloc reportHistoryBloc;

  late LocationEmployeeListBloc locationEmployeeListBloc;

  late RemarkTypeBloc remarkTypeBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    locationService = Provider.of<LocationService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
    reportEmployeeListBloc = ReportEmployeeListBloc(locationService, loginService);
    reportEmployeeListBloc.init();
    reportHistoryBloc = ReportHistoryBloc(locationService, loginService);
    reportHistoryBloc.init("", "","", "");
    locationEmployeeListBloc = LocationEmployeeListBloc(locationService, loginService);
    locationEmployeeListBloc.init();
    remarkTypeBloc = RemarkTypeBloc(locationService);
    remarkTypeBloc.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppTopBar("Report History"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<ReportHistoryBloc, ReportHistoryState>(
      bloc: reportHistoryBloc,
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

  Widget _buildLoading(List<ReportHistoryModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<ReportHistoryModel> model){
    return SingleChildScrollView(
      child: Column(
        children: [
        //  _buildHeadingText("Report History"),
          _buildEmployeeListBody(),
          _buildRemarkTypeBody(),
          _buildDateInputRow(),
          _buildReportHistoryList(model)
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
    return BlocConsumer<LocationEmployeeListBloc, EmployeeListState>(
      bloc: locationEmployeeListBloc,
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
            builder: (context, value, child) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  user.value,
                  style: TextStyle(
                      color: (user.value ==
                          "Select Customer")
                          ? AppColors.grey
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
                  "Select or search User",
                  style:
                  TextStyle(fontSize: 16.dw, fontWeight: FontWeight.w500),
                ),
                TextFormField(
                  onChanged: listNotifier.filterBasedOn,
                  decoration:  InputDecoration(
                      hintText: "search here...",
                      hintStyle: TextStyle(fontSize: 14.dw),
                      contentPadding: EdgeInsets.all(1.dw),
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColors.black,
                        size: 22.dw,
                      ),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey.shade300,),
                        borderRadius: BorderRadius.circular(30.dw)
                    ),
                    focusedBorder:  OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey.shade300),
                        borderRadius: BorderRadius.circular(30.dw)
                    ),
                  ),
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
                                    reportHistoryBloc.init(
                                        custCode.value,
                                        remarkType.value ==  "ALL" ? "" : remarkType.value,
                                        startDateInput.text,
                                        endDateInput.text
                                    );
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

  _buildRemarkTypeBody(){
    return BlocConsumer<RemarkTypeBloc, RemarkTypeState>(
      bloc: remarkTypeBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildRemarkTypeLoading,
            content: _buildRemarkTypeContent,
            success: _buildRemarkTypeContent,
            failed: (form, __) => _buildRemarkTypeContent(form));
      },
    );
  }

  Widget _buildRemarkTypeLoading(List<RemarkTypeModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildRemarkTypeContent(List<RemarkTypeModel> model){
    return InkWell(
      onTap: (){
        _buildRemarkTypeDialog(model);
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
            valueListenable: remarkType,
            builder: (context, value, child) => Text(
              remarkType.value,
              style: const TextStyle(
                  color:  AppColors.black),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _buildRemarkTypeDialog(List<RemarkTypeModel> model) {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            // actionsPadding: EdgeInsets.all(5.dw),
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            // contentPadding: EdgeInsets.all(10.dw),

            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                height: 170.dw,
                child:ListView.builder(
                    itemCount: model.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              remarkType.value = model[index].meaning;
                              Navigator.pop(context);
                              reportHistoryBloc.init(
                                  custCode.value,
                                  remarkType.value ==  "ALL" ? "" : remarkType.value,
                                  startDateInput.text,
                                  endDateInput.text);
                            },
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(5.0.dw),
                              child: Text(model[index].meaning,style: TextStyle(fontSize: 15.dw),),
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
                    })
            ),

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

  _buildReportHistoryList(List<ReportHistoryModel> model){
    return ListView.builder(
      itemCount: model.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 10.dw),
          child: Card(
            color: AppColors.grey.shade50,
            child: Padding(
              padding:  EdgeInsets.only(left: 5.0.dw,bottom: 10.dw,top: 10.dw),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStatusRow(),
                  _buildCardRow("Date", model[index].officePunch),
                  _buildCardRow("Ticket No.", model[index].appId.toString()),
                  _buildCardRow("Customer",model[index].name.isEmpty ? model[index].cust_name_ns : model[index].name),
                  _buildCardRow("Mobile", model[index].mobile),
                  _buildCardRow("Type", model[index].remarkType),
                  _buildCardRow("Remark", model[index].remark),
                 // _buildCardRow("Remark type", model[index].remarkType),
                  _buildCardRow("Location", model[index].address),
                  _buildImageRow("Image",model,index),
                 // SizedBox(height: 10.dh,)
                ],
              ),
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
        Image.asset("assets/images/Pending.png", scale: 14.dw,)
      ],
    );
  }

  _buildImageRow(String heading,List<ReportHistoryModel> model, int index){
    return Row(
      children: [
        _buildHeading(heading),
        _buildColon(),
        _buildImage(model,index)
      ],
    );
  }

  _buildImage(List<ReportHistoryModel> model,int index){
    return Row(
      children: [
        InkWell(
          onTap: (){
            _buildFullImage(model, index);
          },
            child: Image.network(model[index].imagePath,height: 50.dw,width: 50.dw,)),
        // SizedBox(width: 50.dw,),
        // Image.asset("assets/images/mindaIcon.png",height: 60.dw,width: 50.dw,),

      ],
    );
  }

  _buildFullImage(List<ReportHistoryModel> model, int index){
    return  showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          titlePadding:  EdgeInsets.all(0.dw),
          contentPadding: EdgeInsets.all(20.dw),
          insetPadding: EdgeInsets.all(20.dw),
          title: Container(
            alignment: Alignment.topRight,
            child: IconButton(onPressed:(){
              Navigator.pop(context);
            }, icon: const Icon(Icons.close)),),
          content:SizedBox(
              width: double.maxFinite,
              //height: double.maxFinite,
              child:  Image.network(model[index].imagePath,),

          ),
        )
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
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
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
          child: TextFormField(
            cursorColor: AppColors.black,
            controller: controller,
            decoration: InputDecoration(
              // contentPadding: EdgeInsets.all(10.dw),
              hintText: hintText,
              border: InputBorder.none,
              filled: true,
              suffixIcon: const Icon(
                Icons.calendar_month,
              ),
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
                if(startDateInput.text.isNotEmpty && endDateInput.text.isNotEmpty){
                reportHistoryBloc.init(
                    custCode.value,
                    remarkType.value ==  "ALL" ? "" : remarkType.value,
                    startDateInput.text,
                    endDateInput.text);
                }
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
    return  Flexible(
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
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
          child: TextFormField(
            cursorColor: AppColors.black,
            controller: controller,
            decoration: InputDecoration(
                hintText: hintText,
                suffixIcon: const Icon(
                  Icons.calendar_month,
                ),
                filled: true,
                border: InputBorder.none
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
                if(startDateInput.text.isNotEmpty && endDateInput.text.isNotEmpty){
                  reportHistoryBloc.init(
                      custCode.value,
                      remarkType.value,
                      startDateInput.text,
                      endDateInput.text
                  );
                }
              } else {
                // print("Date is not selected");
              }
            },
          ),
        ),
      ),
    );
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