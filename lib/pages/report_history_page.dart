import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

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

  List userType = ["All","Dealer","Employee","Other"];

  String user ="All";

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
          _buildUserTypeDropdown(),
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

  _buildUserTypeDropdown(){
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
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
        width:double.infinity,
        height: 50.dh,
        padding: EdgeInsets.symmetric(horizontal:10.dw),
        // alignment: Alignment.center,
        decoration: BoxDecoration(

            borderRadius: BorderRadius.circular(10.dw),
            color:AppColors.white
        ),
        child: DropdownButton<String>(
          underline: Container(),
          isExpanded: true,
          items: userType.map((e){
            return DropdownMenuItem<String>(
                value: e,
                child: Text(e)
            );

          }).toList(),
          value: user,
          onChanged: (val){
            setState(() {
              user = val!;
              print(user);
            });
          },
        ),
      ),
    );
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
