import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/bloc/location_details_bloc.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/location_details_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:photo_view/photo_view.dart';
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
      appBar: AppTopBar("Employee Report"),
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
        children: [
        //  _buildBoldHeadingText("Employee Report"),
          _buildDateInputRow(),
          _buildReportList(model)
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
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
           color: AppColors.blue),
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
                  startDateInput.text = formattedDate; //set output date to TextField value.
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
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
           color: AppColors.blue),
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


  _buildReportList(List<LocationDetailsModel> model){
    return ListView.builder(
      itemCount: model.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 5.dw, horizontal: 10.dw),
          child: Card(
            color: AppColors.grey.shade50,
            child: Padding(
              padding:  EdgeInsets.all(10.0.dw),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCardRow("By Emp", "${model[index].empCode} - ${model[index].empName}"),
                  _buildCardRow("Customer", model[index].name.isEmpty ? model[index].cust_name_ns : model[index].name),
                  _buildCardRow("Cust. Type", model[index].custType),
                  _buildCardRow("Remark", model[index].remark),
                  _buildCardRow("Remark Type", model[index].remarkType),
                  _buildCardRow("Market", model[index].custCity),
                  _buildCardRow("Location", model[index].address),
                  _buildCardRow("Date", model[index].officePunch),
                  _buildImageRow("Image",model, index),
                  SizedBox(height: 10.dw,)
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
      children: [
        _buildHeading(heading),
        _buildColon(),
        _buildSideText(text)
      ],
    );
  }

  _buildImageRow(String heading,List<LocationDetailsModel> model, int index){
    return Row(
      children: [
        _buildHeading(heading),
        _buildImage(model, index)
      ],
    );
  }

  _buildImage(List<LocationDetailsModel> model, int index){
    return Row(
      children: [
        InkWell(
          onTap: (){
            _buildFullImage(model[index].imagePath);
          },
            child: Image.network(model[index].imagePath,height: 60.dw,width: 50.dw,)),
        // SizedBox(width: 50.dw,),
        // Image.asset("assets/images/mindaIcon.png",height: 60.dw,width: 50.dw,),

      ],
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
            child: IconButton(onPressed:(){
              Navigator.pop(context);
            }, icon: const Icon(Icons.close)),),
          content:SizedBox(
              width: double.maxFinite,
              //height: double.maxFinite,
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
      padding: EdgeInsets.all(2.0.dw),
      child: Text(
        title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            fontSize: 12.dw,
            fontWeight: FontWeight.w500,
            color: color
        ),
      ),
    );
  }

  _buildText1(String title, Color color) {
    return Padding(
      padding: EdgeInsets.all(2.0.dw),
      child: Text(
        title,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            fontSize: 12.dw,
            color: color
        ),
      ),
    );
  }

  _buildHeading(String heading) {
    return SizedBox(
      width: 100.dw,
      child: _buildText(heading, Colors.black),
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



}
