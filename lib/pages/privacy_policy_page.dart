import 'package:flutter/material.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class PrivacyPolicyPage extends StatefulWidget {
  const PrivacyPolicyPage({super.key});

  @override
  State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppTopBar("Privacy & Policy"),
      body: _buildBody(),
    );
  }

  _buildBody(){
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        //  _buildBoldHeadingText("Privacy & Policy"),
          _buildTopText(),
          _buildTopPoints(),
          _buildContainer(),
          _buildContainer1(),
          _buildContainer2(),
          Padding(padding: EdgeInsets.symmetric(horizontal:15.dw),child: _buildHeadingText("Changes"),),
          Padding(padding: EdgeInsets.symmetric(horizontal:15.dw),child:
          _buildText("Our Privacy Policy may change from time to time. We will not reduce your rights under this Privacy Policy without your explicit consent. We will post any privacy policy changes on this page."),
          ),
          SizedBox(height: 50.dh,)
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


  _buildTopPoints(){
    return Padding(
      padding: EdgeInsets.only(left: 30.dw,top: 20.dh,bottom: 20.dh,right: 10.dw),
      child: Column(
        children: [
          _buildRow("What information we collect and why we collect it."),
          SizedBox(height: 10.dh,),
          _buildRow("How we use that information."),
          SizedBox(height: 10.dh,),
          _buildRow("The choices we offer, including how to access and update Information."),
        ],
      )
    );
  }

  _buildTopText(){
    return Padding(
      padding: EdgeInsets.all(10.dw),
      child:  Text("When you use Minda Silca Engineering Pvt. Ltd. services, you trust us with your information. This Privacy Policy is meant to help you understand what data we collect, why we collect it, and what we do with it. This is important; we hope you will take time to read it carefully. As you use our services, we want you to be clear "
          "how we're using information and the ways in which you can protect your privacy. Our Privacy Policy explains",style: TextStyle(fontSize: 14.dw),),
    );
  }

  _buildContainer(){
    return Container(
      color: Colors.grey.shade200,
      margin: EdgeInsets.symmetric(vertical: 10.dw,horizontal: 10),
      padding: EdgeInsets.symmetric(vertical: 10.dw,horizontal: 10.dw),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeadingText("Information we collect"),
          _buildText("We collect information to provide better services to all of our users. We collect information in the following ways:"),
         // _buildSubHeadingText("Here are terms of our standard licence:"),
          SizedBox(height: 10.dh,),
          _buildRow1("Information you give us.",
          "For example, many of our services require you to sign up for a Minda Silca Engineering Pvt. Ltd. "
              "account. When you do, we'll ask for personal information, like your name, email address, "
              "telephone number or credit card to store with your account."),
          SizedBox(height: 10.dh,),
          _buildRow1("Information we get from your use of our services.",
              " We collect information about the services that you use and how you use them. This information includes:"),
          SizedBox(height: 20.dw,),
          _buildRow2("1.","Device information",
              " : We collect device-specific information (such as your hardware model, operating system version, unique device identifiers, and mobile network information including phone number). Minda Silca Engineering Pvt. Ltd. may associate your device identifiers or phone number with your Minda Silca Engineering Pvt. Ltd. account."),
          SizedBox(height: 10.dw,),
          _buildRow2("2.","Log information",
              " : When you use our services or view content provided by Minda Silca Engineering Pvt. Ltd., we automatically collect and store certain information in server logs. This includes:"),
          SizedBox(height: 20.dw,),
          Padding(padding: EdgeInsets.only(left: 20.dw),
            child: _buildRow("Details of how you used our service, such as your search queries."),
          ),
          SizedBox(height: 5.dw,),
          Padding(padding: EdgeInsets.only(left: 20.dw),
            child: _buildRow("Telephony log information like your phone number."),
          ),
          SizedBox(height: 5.dw,),
          Padding(padding: EdgeInsets.only(left: 20.dw),
            child: _buildRow("Internet protocol address."),
          ),
          SizedBox(height: 5.dw,),
          Padding(padding: EdgeInsets.only(left: 20.dw),
            child: _buildRow("Device event information such as crashes, system activity, hardware settings, browser type, browser language, the date and time of your request and referral URL."),
          ),
          SizedBox(height: 20.dw,),
          _buildRow2("3.","Location  information",
              " : When you use Minda Silca Engineering Pvt. Ltd. services, we may collect and process information about your actual location. "
                  "We use various technologies to determine location, including IP address, GPS and other sensors that may."),
          SizedBox(height: 10.dw,),
          _buildRow2("4.","Unique application numbers",
              " : Certain services include a unique application number. This number and information about your installation (for example, the operating "
                  "system type and application version number) may be sent to Minda Silca Engineering Pvt. Ltd."),
          SizedBox(height: 10.dw,),
          _buildRow2("5.","Local storage",
              " : We may collect and store information (including personal information) locally on your device using mechanisms such as application data caches. information we collect when you are signed in to Minda Silca Engineering Pvt. Ltd, in addition to information we obtain about you from partners, may be associated with."),
        ],
      ),
    );
  }

  _buildContainer1(){
    return Container(
      color: Colors.grey.shade200,
      margin: EdgeInsets.symmetric(vertical: 10.dw,horizontal: 10),
      padding: EdgeInsets.symmetric(vertical: 10.dw,horizontal: 10.dw),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeadingText("How we use information we collect"),
          _buildText("We use the Information we collect from all of our services to provide, maintain, protect and improve them, to develop new ones, and to protect Minda Silca Engineering Pvt. Ltd and our users. We also use this information to offer you tailored content. We will ask for your consent before using information for a purpose other than those that are set out in this Privacy Policy. Minda Silca Engineering Pvt. Ltd processes personal information on our servers in many countries around the world. We may process your personal information on a server located outside the country where you live."),
          SizedBox(height: 10.dw,),
          _buildText("Information security"),
          SizedBox(height: 10.dw,),
          _buildText("We work hard to protect Minda Silca Engineering Pvt. Ltd and our users from unauthorized access to or unauthorized alteration, disclosure or destruction of information we hold. In particular:"),
          SizedBox(height: 20.dh,),
          Padding(
              padding: EdgeInsets.only(left: 10.dw),
            child: _buildRow("We encrypt many of our services using SSL."),
          ),
          SizedBox(height: 10.dh,),
          Padding(
            padding: EdgeInsets.only(left: 10.dw),
            child: _buildRow("We review our information collection, storage and processing practices, including physical security measures, to guard against unauthorized access to systems."),
          ),
          SizedBox(height: 10.dh,),
          Padding(
            padding: EdgeInsets.only(left: 10.dw),
            child:  _buildRow("We restrict access to personal information to Minda Silca Engineering Pvt. Ltd employees, contractors and agents who need to know that Information in order to process it for us, and who are subject to strict contractual confidentiality obligations and may be disciplined or terminated if they fail to meet these obligations."),
          ),
        ],
      ),
    );
  }

  _buildContainer2(){
    return Container(
      color: Colors.grey.shade200,
      margin: EdgeInsets.symmetric(vertical: 10.dw,horizontal: 10),
      padding: EdgeInsets.symmetric(vertical: 10.dw,horizontal: 10.dw),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeadingText("When this Privacy Policy applies"),
          _buildText("Our Privacy Policy applies to all services offered by Minda Silca Engineering Pvt. Ltd, its group companies and affiliates, but excludes services that have separate privacy policies that do not incorporate this Privacy Policy. Our Privacy Policy does not apply to services offered by other companies or individuals."),

        ],
      ),
    );
  }

  _buildHeadingText(String text){
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 8.0.dw),
      child: Text(text,style: TextStyle(
        fontSize: 20.dw,
        fontWeight: FontWeight.bold
      ),),
    );
  }

  _buildText(String text){
    return Text(text,style: TextStyle(fontSize: 13.dw),);
  }

  _buildRow(String text){
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset("assets/images/marked.png", scale: 33.dw,),
        SizedBox(width: 10.dw,),
        Flexible(child: _buildText(text))
      ],
    );
  }

  _buildRow1(String text, String text1){
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset("assets/images/marked.png", scale: 33.dw,),
        SizedBox(width: 10.dw,),
        Flexible(
            child:RichText(
              text: TextSpan(

                children:  <TextSpan>[
                  TextSpan(text: text, style: TextStyle(fontSize: 13.dw,color: AppColors.black,fontWeight: FontWeight.bold)),
                  TextSpan(text: text1, style: TextStyle(fontSize: 13.dw,color: AppColors.black,fontWeight: FontWeight.w300)),
                ],
              ),
            )
        )
      ],
    );
  }

  _buildRow2(String number, String text, String text1){
    return Padding(
      padding:  EdgeInsets.only(left: 10.dw),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(number,style: TextStyle(fontSize: 15.dw),),
          SizedBox(width: 10.dw,),
          Flexible(
              child:RichText(
                text: TextSpan(

                  children:  <TextSpan>[
                    TextSpan(text: text, style: TextStyle(fontSize: 13.dw,color: AppColors.black,fontWeight: FontWeight.w500,decoration: TextDecoration.underline)),
                    TextSpan(text: text1, style: TextStyle(fontSize: 13.dw,color: AppColors.black,fontWeight: FontWeight.w300)),
                  ],
                ),
              )
          )
        ],
      ),
    );
  }

}
