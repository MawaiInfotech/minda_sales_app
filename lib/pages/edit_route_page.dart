import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/bloc/edit_route_bloc.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../services/login_service.dart';
import '../services/profile_service.dart';
import '../themes/app_colors.dart';

class EditRoutePage extends StatefulWidget {
   EditRoutePage(this.routeId,this.startDate,this.endDate,this.route,{super.key});

   String routeId;
  String startDate;
  String endDate;
  String route;

  @override
  State<EditRoutePage> createState() => _EditRoutePageState();
}

class _EditRoutePageState extends State<EditRoutePage> {

  TextEditingController startDateInput = TextEditingController();
  TextEditingController endDateInput = TextEditingController();
  TextEditingController marketController = TextEditingController();

  late LoginService loginService;
  late ProfileService profileService;

  late EditRouteBloc editRouteBloc;

  @override
  void initState() {
    super.initState();
    profileService = Provider.of<ProfileService>(context, listen: false);
    loginService =  Provider.of<LoginService>(context, listen: false);
    editRouteBloc = EditRouteBloc(profileService, loginService);
    startDateInput.text = widget.startDate;
    endDateInput.text = widget.endDate;
    marketController.text = widget.route;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar("Edit Market/Route"),
      body: Padding(
        padding:  EdgeInsets.all(20.0.dw),
        child: Column(
          children: [
            _buildDateInputRow(),
            SizedBox(height: 20.dh,),
            _buildTextField(),
            SizedBox(height: 30.dh,),
            _buildSubmitButton()
          ],
        ),
      ),
    );
  }

  _buildDateInputRow(){
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildStartDateContainer("From Date", startDateInput),
        SizedBox(width: 20.dw,),
        _buildEndDateContainer("To Date", endDateInput),
      ],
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
                colors: [
                  AppColors.blue,
                  AppColors.orangeShade300
                ],
            ),
        ),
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
                lastDate: DateTime(2048), //DateTime.now() - not to allow to choose after today.
              );
              if (pickedDate != null) {
                //  print(pickedDate);  pickedDate output format => 2021-03-10 00:00:00.000
                String formattedDate =
                DateFormat('yyyy-MM-dd').format(pickedDate);
                //  print(formattedDate); //formatted date output using intl package =>  2021-03-16
                setState(() {
                  startDateInput.text = formattedDate; //set output date to TextField value.
                });
              } else {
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
                  endDateInput.text = formattedDate; //set output date to TextField value.
                });
                // if(startDateInput.text.isNotEmpty && endDateInput.text.isNotEmpty){
                //   newletterBloc.init(token, startDateInput.text, endDateInput.text);
                // }
              } else {
                // print("Date is not selected");
              }
            },
          ),
        ),
      ),
    );
  }

  _buildTextField(){
    return Container(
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
        height: 55.dw,
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10.dw)
        ),
        child: TextField(
          controller: marketController,
          decoration: InputDecoration(
              hintText: "Enter Market/Route",
              hintStyle: TextStyle(
                  fontSize: 18.dw
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal:10.dw)
          ),
        ),
      ),
    );
  }

  _buildSubmitButton(){
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.red,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.dw)
            )
        ),
        onPressed: (){
          editMarketRoute();
        },
        child: const Center(child: Text("Submit"))
    );
  }

  editMarketRoute() async{
    await editRouteBloc.init(widget.routeId,marketController.text,startDateInput.text,endDateInput.text,);
    final state= editRouteBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
          Navigator.pop(context,true);
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }

}
