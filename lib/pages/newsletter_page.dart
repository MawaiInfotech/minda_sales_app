import 'package:flutter/material.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';
import '../widgets/app_top_bar.dart';

class NewsletterPage extends StatefulWidget {
  const NewsletterPage({super.key});

  @override
  State<NewsletterPage> createState() => _NewsletterPageState();
}

class _NewsletterPageState extends State<NewsletterPage> {

  final List<String> _monthList = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ];

  List name = [
    "NEWSLETTER DEC 2022",
    "NEWSLETTER JAN 2023",
    "NEWSLETTER FEB 2023",
    "NEWSLETTER MAR 2023",
    "NEWSLETTER APR 2023",
    "NEWSLETTER MAY 2023",
    "NEWSLETTER JUN 2023",
    "NEWSLETTER JUL 2023",
    "NEWSLETTER AUG 2023",
    "NEWSLETTER SEP 2023",
    "NEWSLETTER OCT 2023",
    "NEWSLETTER NOV 2023",
  ];

  final List<String> _yearList = [];
  late int selectedMonthIndex;
  late int selectedYearIndex;
  String selectedMonth = "";
  String selectedYear = "";

  @override
  void initState() {
    for (int i = 2000; i <= 2024; i++) {
      _yearList.add(i.toString());
    }
    selectedMonthIndex = 0;
    selectedYearIndex = _yearList.indexOf(2024.toString());
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        selectedMonth = _monthList[selectedMonthIndex];
        selectedYear = _yearList[selectedYearIndex];
      });
    });
    print(selectedMonth);
    print(selectedMonthIndex);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeadingText("Newsletter"),
            _buildMonthYearDropdown(),
            _buildNewsletterList()
          ],
        ),
      ),
    );
  }

  _buildMonthYearDropdown(){
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 10.0.dw),
      child: Row(

        children: [
          Expanded(
            child: Container(
              width: ScreenSizeConfig.getFullWidth,
              margin: EdgeInsets.all(10.dw),
              padding: EdgeInsets.all(1.dw),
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
               // width: 160.dw,
                height: 50.dh,
                padding: EdgeInsets.symmetric(horizontal: 10.dw),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.dw),
                  color: AppColors.white
                ),
                child: DropdownButton<String>(
                  isExpanded: true,
                  underline: Container(),
                  items: _monthList.map((e){
                    return DropdownMenuItem<String>(
                        value: e,
                        child: Text(e,style: TextStyle(fontSize: 14.dw),)
                    );

                  }).toList(),
                  value: selectedMonth,
                  onChanged: (val){
                    setState(() {
                      selectedMonthIndex  = _monthList.indexOf(val!);
                      selectedMonth = val;
                      print(selectedMonth);
                    });
                  },
                ),
              ),
            ),
          ),
           SizedBox(width: 10.dw),
          Expanded(
            child: Container(
              width: ScreenSizeConfig.getFullWidth,
              margin: EdgeInsets.all(10.dw),
              padding: EdgeInsets.all(1.dw),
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
                height: 50.dh,
                padding: EdgeInsets.symmetric(horizontal: 10.dw),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.dw),
                  color: AppColors.white
                ),
                child: DropdownButton<String>(
                  isExpanded: true,
                  underline: Container(),
                  items: _yearList.map((e){
                    return DropdownMenuItem<String>(
                        value: e,
                        child:  Text(e,style: TextStyle(fontSize: 14.dw),)
                    );

                  }).toList(),
                  value: selectedYear,
                  onChanged: (val){
                    setState(() {
                      selectedYear = val!;
                      print(selectedYear);
                    });
                  },
                ),
              ),
            ),
          ),
          SizedBox(width: 20.dw,),
          Icon(Icons.filter_alt,size: 35.dw,)
        ],
      ),
    );
  }

  _buildHeadingText(String title){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw, horizontal: 8.dw),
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

  _buildNewsletterList(){
    return ListView.builder(
      itemCount: name.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Container(
          width: ScreenSizeConfig.getFullWidth,
          margin: EdgeInsets.all(10.dw),

          decoration:BoxDecoration(
              borderRadius: BorderRadius.circular(5.dw),
              gradient: LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [
                    AppColors.blue,
                    AppColors.orangeShade300
                  ])),
          child: Card(
            margin: EdgeInsets.all(1.5.dw),
            color: AppColors.grey.shade100,
            child: Padding(
              padding:  EdgeInsets.all(8.0.dw),
              child: Row(
                children: [
                  _buildImage(),
                  Expanded(
                    child: Padding(
                      padding:  EdgeInsets.only(left: 8.0.dw),
                      child: Text(name[index],style:  TextStyle(color: AppColors.black,fontSize: 13.dw),),
                    ),
                  ),
                  Image.asset("assets/images/download.png",scale: 17,)
                ],
              ),
            ),
          ),
        );
      },);
  }

  _buildImage(){
    return SizedBox(height: 50.dw,width: 50.dw,);
  }
}
