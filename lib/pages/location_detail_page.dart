import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/bloc/location_details_bloc.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/location_details_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';
import '../model/location_details_model.dart';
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

  late LocationService locationService;

  late LoginService loginService;

  late LocationDetailsBloc locationDetailsBloc;

  @override
  void initState() {
    super.initState();
    locationService = Provider.of<LocationService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
    locationDetailsBloc = LocationDetailsBloc(locationService, loginService);
    locationDetailsBloc.init("", "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      body:_buildBody()

    );
  }

  _buildBody() {
    return BlocConsumer<LocationDetailsBloc, LocationDetailsState>(
      bloc: locationDetailsBloc,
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

  Widget _buildLoading(List<LocationDetailsModel> categoryModel) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<LocationDetailsModel> model) {
    return  SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBoldHeadingText("Location Details"),
          _buildDateInputRow(),
          _buildLocationDetailList(model)
        ],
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
                  locationDetailsBloc.init(endDateInput.text, startDateInput.text);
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
                  locationDetailsBloc.init(endDateInput.text, startDateInput.text);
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

  _buildLocationDetailList(List<LocationDetailsModel> model){
    return ListView.builder(
      itemCount: model.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Card(
            margin: EdgeInsets.all(10.dw),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.dw)),
            elevation: 4.dw,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildDate(model,index),
                Padding(padding: EdgeInsets.all(10.dw),child:  _buildAddressText(model[index].address),)

              ],
            ));
      },
    );
  }

  _buildDate(List<LocationDetailsModel> model, int index){
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      padding: EdgeInsets.all(5.dw),
      decoration: BoxDecoration(
          color:AppColors.lightBlue,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(10.dh), topRight: Radius.circular(10.dh))
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildText(model[index].punchTypeMain),
          _buildText(model[index].date),
          _buildText(model[index].time),
        ],
      )
    );
  }



  _buildText(String title){
    return Text(title,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 14.dw,fontWeight: FontWeight.w500,
          color: AppColors.black),);
  }

  _buildAddressText(String title){
    return Text(title,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 13.dw,
          color: AppColors.black),);
  }
}
