import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/bloc/complain_employee_list_bloc.dart';
import 'package:minda_sales/bloc/complain_history_bloc.dart';
import 'package:minda_sales/model/complain_employee_list_model.dart';
import 'package:minda_sales/model/complain_history_model.dart';
import 'package:minda_sales/pages/complain_progress_page.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/state/complain_employee_list_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';

import '../prefbox.dart';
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

  List typeName = ["ALL","GENERAL","TECHNICAL", "COMMERCIALS","LOGISTICS"];


  TextEditingController startDateInput = TextEditingController();
  TextEditingController endDateInput = TextEditingController();

  ValueNotifier<String> user = ValueNotifier("Select Customer");
  ValueNotifier<String> custCode = ValueNotifier("");
  ValueNotifier<String> type1 = ValueNotifier("ALL");

  late FeedbackService feedbackService;

  late LoginService loginService;

  late ComplainEmployeeListBloc complainEmployeeListBloc;

  late ComplainHistoryBloc complainHistoryBloc;

  int selectedOption = 1;



  @override
  void initState() {
    super.initState();
    feedbackService = Provider.of<FeedbackService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
    complainEmployeeListBloc = ComplainEmployeeListBloc(feedbackService, loginService);
    complainEmployeeListBloc.init();
    complainHistoryBloc = ComplainHistoryBloc(feedbackService, loginService);
    complainHistoryBloc.init("",userType == "E"?"" : userCode, "", "", "");
    statusValue = "ALL";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey.shade100,
      appBar:  const AppTopBar("Complain History"),
      bottomNavigationBar: _buildBottomBar(),
      body: _buildBody(),
    );
  }
  _buildBody() {
    return BlocConsumer<ComplainHistoryBloc, ComplainHistoryState>(
      bloc: complainHistoryBloc,
      listener: (_, state) {
        //  print('Current state: $state');
      },
      builder: (_, state) {
        return state.when(
            loading: _buildLoading,
            content: _buildContent,
            success: _buildContent,
            failed: (form, error) => _buildError(error));
      },
    );
  }

  Widget _buildLoading(List<ComplainHistoryModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildError(String errorMessage) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            errorMessage, // Display the error message

          ),
          ElevatedButton(
            onPressed: () {
              // Retry fetching data
              complainHistoryBloc.init(
                  "",
                  userType == "E" ? "" : userCode,
                  "",
                  "",
                  ""
              );
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(List<ComplainHistoryModel> model){
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 10.dh,),
          userType == "E" ?_buildEmployeeListBody() : const SizedBox(),
          _buildTypeDropdown(),
          _buildDateInputRow(),
          _buildStatusContainer(),
          _buildComplainHistoryList(model)
        ],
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
            failed: (form, __) => _buildEmployeeContent(form)
        );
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
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          gradient: const LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [
              AppColors.blue,
              AppColors.blue
            ],
          ),
        ),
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
            builder: (context, value, child) => Text(user.value, style: TextStyle(color: (user.value == "Select Customer") ? AppColors.grey : AppColors.black),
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
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Select or search User", style: TextStyle(fontSize: 16.dw, fontWeight: FontWeight.w500),),
                TextFormField(
                  onChanged: listNotifier.filterBasedOn,
                  decoration:  InputDecoration(
                    hintText: "search here...",
                    hintStyle: TextStyle(fontSize: 14.dw),
                    prefixIcon: Icon(
                      Icons.search,
                      color: AppColors.black,
                      size: 22.dw,
                    ),
                  ),
                ),
              ],
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                //height: 200.dw,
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
                                    custCode.value = list[index].tokenId;
                                    Navigator.pop(context);
                                    complainHistoryBloc.init(
                                        type1.value == "ALL" ? "" : type1.value,
                                        userType ==  "E" ? custCode.value : userCode,
                                        statusValue,
                                        startDateInput.text,
                                        endDateInput.text
                                    );
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text("${list[index].name} - ${list[index].mobileNo}",style: TextStyle(fontSize: 15.dw),),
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



  _buildTypeDropdown(){
    return InkWell(
      onTap: (){
        _buildTypeListDialog();
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.only(left:10.dw,right: 10.dw,bottom: 10.dw),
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
            valueListenable: type1,
            builder: (context, value, child) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  type1.value,
                  style: const TextStyle(color: AppColors.black),
                ),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _buildTypeListDialog() {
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
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                //   height: 160.dw,
                child:ListView.builder(
                    itemCount: typeName.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              type1.value = typeName[index];
                              Navigator.pop(context);
                              complainHistoryBloc.init(
                                  type1.value == "ALL" ? "" : type1.value,
                                  userType == "E" ? custCode.value : userCode,
                                  statusValue,
                                  startDateInput.text,
                                  endDateInput.text
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.all(5.0.dw),
                              width: double.infinity,
                              child: Text(typeName[index],style: TextStyle(fontSize: 15.dw),),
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
      padding:  EdgeInsets.symmetric(horizontal:10.dw,vertical: 3.dh),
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
        padding: EdgeInsets.all(1.dw),
        decoration:BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            gradient: const LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [
                  AppColors.blue,
                  AppColors.blue
                ])),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            color: AppColors.white,
          ),
          child: TextFormField(
            cursorColor: AppColors.black,
            controller: controller,
            style: TextStyle(fontSize: 14.dw),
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
                lastDate: DateTime.now(), //DateTime.now() - not to allow to choose after today.
              );
              if (pickedDate != null) {
                //  print(pickedDate);  pickedDate output format => 2021-03-10 00:00:00.000
                String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
                //  print(formattedDate); //formatted date output using intl package =>  2021-03-16
                setState(() {
                  startDateInput.text = formattedDate; //set output date to TextField value.
                });

                if(startDateInput.text.isNotEmpty && endDateInput.text.isNotEmpty){
                  complainHistoryBloc.init( type1.value == "ALL" ? "" : type1.value, userType == "E" ? custCode.value : userCode, statusValue, startDateInput.text, endDateInput.text);
                }
              } else {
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
        padding: EdgeInsets.all(1.dw),
        decoration:BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            gradient: const LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [
                  AppColors.blue,
                  AppColors.blue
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
                lastDate: DateTime.now(), //DateTime.now() - not to allow to choose after today.
              );
              if (pickedDate != null) {
                //  print(pickedDate);  pickedDate output format => 2021-03-10 00:00:00.000
                String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
                //  print(formattedDate); //formatted date output using intl package =>  2021-03-16
                setState(() {
                  endDateInput.text = formattedDate; //set output date to TextField value.
                });
                if(startDateInput.text.isNotEmpty && endDateInput.text.isNotEmpty){
                  complainHistoryBloc.init(type1.value == "ALL" ? "" : type1.value, userType == "E" ? custCode.value : userCode, statusValue, startDateInput.text, endDateInput.text);
                }
              } else
              {
                // print("Date is not selected");
              }
            },
          ),
        ),
      ),
    );
  }

  _buildStatusContainer(){
    return InkWell(
      onTap: (){
        _buildStatusListDialog();
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          gradient: const LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [
              AppColors.blue,
              AppColors.blue
            ],
          ),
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
                  statusValue, style: const TextStyle(color:  AppColors.black),
                ),
              ),
              const Icon(Icons.arrow_drop_down)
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
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(10),),),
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
                          complainHistoryBloc.init(type1.value == "ALL" ? "" : type1.value,userType == "E" ? custCode.value : userCode, statusValue, startDateInput.text, endDateInput.text);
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

  _buildComplainHistoryList(List<ComplainHistoryModel> model){
    return ListView.builder(
      itemCount: model.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding:  EdgeInsets.symmetric(horizontal: 8.0.dw,vertical: 5.dw),
          child: Card(
            color: AppColors.white,
            child: Padding(
              padding:  EdgeInsets.all(5.0.dw),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDateStatusRow("Date", model[index].date,model[index].status),
                  _buildCardRow("Ticket No.", model[index].token),
                  _buildCardRow("Customer", model[index].name),
                  _buildCardRow("Mobile", model[index].mobile),
                  _buildCardRow("Cust. Type", model[index].customerType),
                  _buildCardRow("Address", model[index].address),
                  _buildCardRow("Pin code", model[index].pinCode),
                  _buildCardRow("Type", model[index].type),
                  _buildCardRow("Remark", model[index].remark),
                  _buildImageRow("Image",model,index),
                  SizedBox(height: 10.dh,),
                  Center(
                    child: TextButton(onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ComplainProgressPage(
                            model[index].token,
                            remark:  model[index].remark,
                            images: [
                              model[index].image1,
                              model[index].image2,
                              model[index].image3,
                              model[index].image4,

                            ],
                          ),
                        ),
                      );
                    },
                      style: TextButton.styleFrom(
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap
                      ), child: Text("*Click to view complaint progress details ",
                        style: TextStyle(fontSize: 15.dw,color: AppColors.red),textAlign: TextAlign.center,),
                    ),
                  )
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeading(heading),
        _buildColon(),
        _buildSideText(text)
      ],
    );
  }

  _buildDateStatusRow(String heading, String text,String text1){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [_buildHeading(heading), _buildColon(), _buildSideText1(text,text1)],
    );
  }


  _buildImageRow(String heading,List<ComplainHistoryModel> model, int index){
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeading(heading),
        _buildColon(),
        _buildImage(model,index)
      ],
    );
  }

  _buildImage(List<ComplainHistoryModel> model,int index){
    //  print(model[index].image1);
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 70.dh,
            width: 60.dw,
            decoration: BoxDecoration(
                color: AppColors.grey.shade200,
                borderRadius: BorderRadius.circular(5.dw)
            ),
            child: InkWell(
              onTap: (){
                _buildFullImage(model[index].image1);
              },
              child:  Image.network(
                  model[index].image1,
                  errorBuilder: (BuildContext context,
                      Object exception,
                      StackTrace? stackTrace) {
                    return Image.asset(
                      "assets/images/no_image.png",
                      fit: BoxFit.cover,
                      width: 60.dw,
                      height: 70.dh,
                    );
                  }),
            ),
          ),
          //
          Container(
            height: 70.dh,
            width: 60.dw,
            decoration: BoxDecoration(
                color: AppColors.grey.shade200,
                borderRadius: BorderRadius.circular(5.dw)
            ),
            child: InkWell(
              onTap: (){
                _buildFullImage(model[index].image2);
              },
              child:  Image.network(model[index].image2,
                  errorBuilder: (BuildContext context,
                      Object exception,
                      StackTrace? stackTrace) {
                    return Image.asset(
                      "assets/images/no_image.png",
                      fit: BoxFit.cover,
                      width: 60.dw,
                      height: 70.dh,
                    );
                  }),
            ),
          ),
          Container(
            height: 70.dh,
            width: 60.dw,
            decoration: BoxDecoration(
                color: AppColors.grey.shade200,
                borderRadius: BorderRadius.circular(5.dw)
            ),
            child: InkWell(
              onTap: (){
                _buildFullImage(model[index].image3);
              },
              child:  Image.network(model[index].image3,
                  errorBuilder: (BuildContext context,
                      Object exception,
                      StackTrace? stackTrace) {
                    return Image.asset(
                      "assets/images/no_image.png",
                      fit: BoxFit.cover,
                      height: 70.dh,
                      width: 60.dw,
                    );
                  }),
            ),
          ),
          Container(
            height: 70.dh,
            width: 60.dw,
            decoration: BoxDecoration(
                color: AppColors.grey.shade200,
                borderRadius: BorderRadius.circular(5.dw)
            ),
            child: InkWell(
              onTap: (){
                _buildFullImage(model[index].image4);
              },
              child: Image.network(model[index].image4,
                  errorBuilder: (BuildContext context,
                      Object exception,
                      StackTrace? stackTrace) {
                    return Image.asset(
                      "assets/images/no_image.png",
                      fit: BoxFit.cover,
                      height: 70.dh,
                      width: 60.dw,
                    );
                  }),
            ),
          ),
        ],
      ),
    );
  }

  _buildFullImage(String img){
    return  showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          titlePadding:  EdgeInsets.all(0.dw),
          contentPadding: EdgeInsets.all(20.dw),
          insetPadding: EdgeInsets.all(20.dw),
          title: Container(
            alignment: Alignment.topRight,
            child: IconButton(
              onPressed:(){
                Navigator.pop(context);
              },
              icon: const Icon(Icons.close),
            ),
          ),
          content:SizedBox(
              width: double.maxFinite,
              child: PhotoView(
                tightMode: true,
                imageProvider:  NetworkImage(img,),
              )
          ),
        )
    );
  }

  _buildText(String title, Color color) {
    return Padding(
      padding: EdgeInsets.all(1.0.dw),
      child: Text(
        title,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            fontSize: 12.dw, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }

  _buildText1(String title, Color color) {
    return Padding(
      padding: EdgeInsets.all(1.0.dw),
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
      width: 80.dw,
      child: _buildText(heading, AppColors.black),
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

  _buildSideText1(String text,String text1) {
    return Expanded(
        child:
        Padding(
          padding:  EdgeInsets.only(right: 8.0.dw),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildText1(text, AppColors.black),
              Text(text1,style: TextStyle(fontSize: 12.dw,fontWeight: FontWeight.w500,
                  color: text1 == "RESOLVED" ? AppColors.green : AppColors.black),)
            ],
          ),
        )
    );
  }


  _buildBottomBar(){
    return SafeArea(
      child: Container(
        height: 80.dh,
        padding: EdgeInsets.all(10.dw),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.red),
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.complainPage);
          },
          child: const Center(child: Text("Add Complain")),
        ),),
    );
  }

}

class SearchableEmployeeListNotifier extends ValueNotifier<List<ComplainEmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
    // print("INITIAL VALUE WAS $value");
  }

  late List<ComplainEmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.name.toLowerCase().startsWith(query)
          || e.mobileNo.toLowerCase().startsWith(query)).toList();
    }
    notifyListeners();
  }
}