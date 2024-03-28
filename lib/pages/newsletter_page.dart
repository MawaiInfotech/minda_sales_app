import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:minda_sales/bloc/newletter_bloc.dart';
import 'package:minda_sales/model/newletter_model.dart';
import 'package:minda_sales/state/newletter_state.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/homepage_service.dart';
import '../services/login_service.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';
import '../widgets/app_top_bar.dart';

class NewsletterPage extends StatefulWidget {
  const NewsletterPage({super.key});

  @override
  State<NewsletterPage> createState() => _NewsletterPageState();
}

class _NewsletterPageState extends State<NewsletterPage> {

  TextEditingController startDateInput = TextEditingController();
  TextEditingController endDateInput = TextEditingController();

  late NewletterBloc newletterBloc;

  var token;

  @override
  void initState() {
    super.initState();
    final homePageService = Provider.of<HomePageService>(context, listen: false);
    final loginService = Provider.of<LoginService>(context, listen: false);
    token = loginService.getCurrentUser!.token!;
    newletterBloc = NewletterBloc(homePageService);
    newletterBloc.init(token, "", "");
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppTopBar("Newsletter"),
      body: _buildBody()
    );
  }

  _buildBody() {
    return BlocConsumer<NewletterBloc, NewletterState>(
      bloc: newletterBloc,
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

  Widget _buildLoading(List<NewletterModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<NewletterModel> model){
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         // _buildHeadingText("Newsletter"),
          _buildDateInputRow(),
          _buildNewsletterList(model)
        ],
      ),
    );
  }



  _buildHeadingText(String title){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw,),
      child: Container(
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
                lastDate: DateTime.now(), //DateTime.now() - not to allow to choose after today.
              );
              if (pickedDate != null) {
                //  print(pickedDate);  pickedDate output format => 2021-03-10 00:00:00.000
                String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
                //  print(formattedDate); //formatted date output using intl package =>  2021-03-16

                setState(() {
                  startDateInput.text =
                      formattedDate; //set output date to TextField value.
                });
                if(startDateInput.text.isNotEmpty && endDateInput.text.isNotEmpty){
                  newletterBloc.init(token, startDateInput.text, endDateInput.text);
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
                  newletterBloc.init(token, startDateInput.text, endDateInput.text);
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

  _buildNewsletterList(List<NewletterModel> model){
    return ListView.builder(
      itemCount: model.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Container(
          width: ScreenSizeConfig.getFullWidth,
          margin: EdgeInsets.all(10.dw),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.dw),
              gradient: LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [
                    AppColors.blue,
                    AppColors.orangeShade300,
                  ],
              ),
          ),
          child: Card(
            margin: EdgeInsets.all(1.5.dw),
            color: AppColors.grey.shade100,
            child: Padding(
              padding: EdgeInsets.all(8.0.dw),
              child: Row(
                children: [
                  InkWell(
                    onTap: (){
                      _buildFullImage(model, index);
                    },
                    child: Image.network(
                    model[index].imagePath,
                    width: 70.dw,
                    height: 40.dw,
                    fit: BoxFit.cover,
                    errorBuilder: (BuildContext context, Object exception,
                        StackTrace? stackTrace) {
                      return  Image.asset("assets/images/silcaman.jpg",width: 40.dw, height: 40.dw,scale: 2,fit: BoxFit.cover,);
                    },),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.0.dw),
                      child: Text(
                        model[index].name,
                        style: TextStyle(color: AppColors.black, fontSize: 13.dw),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        backgroundColor: AppColors.red.shade600,
                        fixedSize: Size(40.dw, 40.dh)),
                    onPressed: () async {
                      final url = model[index].pdfPath;
                      if (await canLaunchUrl(Uri.parse(url))) {
                        await launch(url);
                      } else {
                        throw 'Could not launch : $url';
                      }
                    },
                    child: const Icon(Icons.arrow_downward_outlined),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  _buildFullImage(List<NewletterModel> model, int index){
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
                imageProvider: NetworkImage(model[index].imagePath,),
              )
          ),
        )
    );
  }

}
