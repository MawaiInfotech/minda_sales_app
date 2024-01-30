import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class LocationDetailsPage extends StatefulWidget {
  const LocationDetailsPage({super.key});

  @override
  State<LocationDetailsPage> createState() => _LocationDetailsPageState();
}

class _LocationDetailsPageState extends State<LocationDetailsPage> {

  TextEditingController startDateInput = TextEditingController();
  TextEditingController endDateInput = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar(),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBoldHeadingText("Location Details"),
            _buildDateInputRow(),
            _buildLocationDetailList()
          ],
        ),
      ),

    );
  }

  _buildBoldHeadingText(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw,),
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

  _buildHeadingText(String title){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw, horizontal: 8.dw),
      child: Container(
        child: Padding(
          padding: EdgeInsets.all(8.0.dw),
          child: Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.dw),
          ),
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

  _buildLocationDetailList(){
    return ListView.builder(
      itemCount: 5,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Container(
          width: ScreenSizeConfig.getFullWidth,
          margin: EdgeInsets.all(10.dw),
          child: Card(
              margin: EdgeInsets.all(10.dw),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.dw)),
              elevation: 10.dw,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDate(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildCheckIn(),
                      _buildCheckOut()

                    ],
                  ),
                ],
              ))
        );
      },
    );
  }

  _buildDate(){
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      decoration: BoxDecoration(
          color:AppColors.lightBlue,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(20.dh), topRight: Radius.circular(20.dh))
      ),
      child: Padding(
        padding: EdgeInsets.all(5.0.dh),
        child: Text("20/01/2024",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18.dw, fontWeight: FontWeight.w600, color: AppColors.black),),
      ),
    );
  }

  _buildCheckIn(){
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeadingText("Check-In"),
        _buildText("9:30"),
        _buildText("Noida"),
      ],
    );
  }

  _buildCheckOut(){
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeadingText("Check-Out"),
        _buildText("9;45"),
        _buildText("Noida"),
      ],
    );
  }

  _buildText(String title){
    return Container(
      width: 150.dw,
      margin: EdgeInsets.only(left: 10.dw,bottom: 8.dw),
      child: Text(title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 16.dw,
            fontWeight: FontWeight.w700,color: AppColors.black),),
    );
  }
}
