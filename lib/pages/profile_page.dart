import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:slider_button/slider_button.dart';

import '../routes/app_routes.dart';
import '../themes/app_colors.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const AppTopBar(),
      bottomNavigationBar: _buildButton(),
      body: _buildBody(),
    );
  }
  _buildBody(){
    return SingleChildScrollView(
      child: Column(
       // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Container(
              margin: EdgeInsets.only(top: 50.dw),
              height: 120.dw,
              width: 120.dw,
              padding: EdgeInsets.all(2.dw),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                  gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        AppColors.orangeShade100,
                        AppColors.lightBlue,
                      ])
              ),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.white,
                  image: DecorationImage(image: AssetImage("assets/images/boy.png"))
                ),
              ),
            ),
          ),
          _buildName(),
          _buildEmailRow(Icons.phone_android," 7982381603"),
          _buildEmailRow(Icons.email_outlined," sanchit.kaul@mindasilca.com"),
         SizedBox(height: 40.dh,),
         _buildReportContainer("assets/images/report1.png", "My Reports",1),
         _buildReportContainer("assets/images/report.png", "Emp Reports",2),
          SizedBox(height: 20.dh,),
          _buildAddMarketContainer(),

         // _buildButton()
        ],
      ),
    );
  }

  _buildName(){
    return  Padding(
      padding: EdgeInsets.only(top: 10.dw),
      child: Text("Sanchit Kaul",style: TextStyle(
          fontSize: 29.dw,
          fontWeight: FontWeight.bold
      ),),
    );
  }

  _buildEmailRow(IconData icon,String text){
    return  Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
         Icon(icon),
        Text(text,style: TextStyle(color: AppColors.grey.shade800),),
      ],
    );
  }

  _buildReportContainer(String image, String text,int index){
    return  InkWell(
      onTap: (){
        if(index == 1){
          Navigator.pushNamed(context, AppRoutes.reportHistoryPage);
        }
        if(index == 2){
          Navigator.pushNamed(context, AppRoutes.employeeReportPage);
        }
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(vertical: 5.dw,horizontal: 20.dw),
        padding: EdgeInsets.symmetric(vertical: 10.dw,horizontal: 20.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50.dw),
            color: AppColors.grey.shade100
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Image.asset(image,scale: 15.dw,),
                SizedBox(width: 15.dw,),
                Text(text,style: TextStyle(
                    fontSize: 19.dw,
                    fontWeight: FontWeight.w500
                ),)
              ],
            ),
            Image.asset("assets/images/right_arrow.png",scale: 14.dw,),
          ],
        ),
      ),
    );
  }

  _buildAddMarketContainer(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 25.dw,vertical: 10.dw),
      decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.orangeShade100,
                AppColors.lightBlue,

              ]),
        borderRadius: BorderRadius.circular(30.dw)
      ),
      child: Text("Add Market/Route",style: TextStyle(
        fontSize: 18.dw,
        fontWeight: FontWeight.bold,

      ),),
    );
  }

  _buildButton(){
    return Container(
      height: 100.dh,
   //   width: double.infinity,
      padding:  EdgeInsets.all(10.dw),
      child:SliderButton(
        width: double.infinity,
        height: 90.dw,
        buttonColor: AppColors.blue,


        action: () {},

        label: Text(
      "Slide to day end",
      style: TextStyle(
          color: AppColors.black, fontWeight: FontWeight.w500, fontSize: 20.dw),
        ),
          alignLabel: const Alignment(0.2, 0),
        icon: Icon(Icons.power_settings_new,size: 40.dw,color: AppColors.white,)


      ),
    );
  }
}
