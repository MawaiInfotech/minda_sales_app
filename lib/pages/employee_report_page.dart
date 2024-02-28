import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class EmployeeReportPage extends StatefulWidget {
  const EmployeeReportPage({super.key});

  @override
  State<EmployeeReportPage> createState() => _EmployeeReportPageState();
}

class _EmployeeReportPageState extends State<EmployeeReportPage> {

  TextEditingController startDateInput = TextEditingController();
  TextEditingController endDateInput = TextEditingController();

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
          _buildHeadingText("Employee Report"),
          _buildDateInputRow(),
          _buildReportList()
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

  _buildReportList(){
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

                _buildCardRow("By Emp", "E1837-Shaurya Pratap Singh"),
                _buildCardRow("Customer", "Pankaj"),
                _buildCardRow("Cust. Type", "Key Cutter"),
                _buildCardRow("Remark", "discussion about sales and collection"),
                _buildCardRow("Remark Type", "Marketing Activity"),
                _buildCardRow("Market", "Amritsar"),
                _buildCardRow("Location", "4, Queens Road, Crystal Chowk, INA Colony, Amritsar, Punjab 143001, India"),
                _buildCardRow("Date", "01-Dec-2023 14:51:01"),
                _buildImageRow("Image")
                // Divider(
                //   height: 5.dh,
                //   color: AppColors.black,
                // ),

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
            fontSize: 15.dw,color: color),
      ),
    );
  }

  _buildHeading(String heading) {
    return SizedBox(
      width: 130.dw,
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
    return  Expanded(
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
    return  Expanded(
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
