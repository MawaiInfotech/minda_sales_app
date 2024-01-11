import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

import '../routes/app_routes.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class ComplainHistoryPage extends StatefulWidget {
  const ComplainHistoryPage({super.key});

  @override
  State<ComplainHistoryPage> createState() => _ComplainHistoryPageState();
}

class _ComplainHistoryPageState extends State<ComplainHistoryPage> {

  TextEditingController startDateInput = TextEditingController();
  TextEditingController endDateInput = TextEditingController();

  List userType = ["All","Dealer","Employee","Other"];

  String user ="All";

  int selectedOption = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      bottomNavigationBar: _buildBottomBar(),
      body: _buildBody(),
    );
  }

  _buildBody(){
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeadingText("Complain History"),
          _buildSearchField(),
          _buildUserTypeDropdown(),
          _buildDateInputRow(),
          _buildRadioButtonRow(),
          // const Expanded(child: Center(child: Text("No Data"))),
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

  _buildSearchField() {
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
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10.dw)
        ),
        child: TextField(
          style: TextStyle(fontSize: 14.dw),
          onChanged: (String){},
          decoration: InputDecoration(
            hintText: "Search Category",
            hintStyle:  TextStyle(fontSize: 14.dw),
            filled: true,
            prefixIcon: Icon(
              Icons.search,
              color: AppColors.black,
              size: 20.dw,
            ),
          border: InputBorder.none
          ),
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
                child: Text(e,style: TextStyle(fontSize: 14.dw),)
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

  _buildRadioButtonRow(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
       Row(children: [
         Radio<int>(
           value: 1,
           groupValue: selectedOption,
           onChanged: (int? value) {
             setState(() {
               selectedOption = value!;
             });
           },
         ),
         const Text("All")
       ],),
        Row(children: [
          Radio<int>(
            value: 2,
            groupValue: selectedOption,
            onChanged: (int? value) {
              setState(() {
                selectedOption = value!;
              });
            },
          ),
          const Text("Pending")
        ],),
        Row(children: [
          Radio<int>(
            value: 3,
            groupValue: selectedOption,
            onChanged: (int? value) {
              setState(() {
                selectedOption = value!;
              });
            },
          ),
          const Text("Resolved")
        ],)
      ],
    );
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

  _border() => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.dh),
      borderSide: const BorderSide(color: AppColors.black));
}
