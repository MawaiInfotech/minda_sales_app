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
      appBar: const AppTopBar(),
      body: _buildBody(),
    );
  }

  _buildBody(){
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBoldHeadingText("Privacy & Policy"),
        //  _buildImage(),
          _buildTopText(),
          _buildTopPoints(),
          _buildContainer(),
          _buildContainer1()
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

  _buildImage(){
    return SizedBox(
      width: double.infinity,
      height: 120.dh,
      child: Image.asset("assets/images/privacy_policy.png",scale: 3,),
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
          _buildSubHeadingText("Here are terms of our standard licence:"),
          _buildRow("The Standard License grants you a non-exclusive right to make us you have purchased."),
          SizedBox(height: 10.dw,),
          _buildRow("The Standard License grants you a non-exclusive right to make us you have purchased."),
          _buildSubHeadingText("If you opt for Standard Licence"),
          SizedBox(height: 10.dw,),
          _buildRow("The Standard License grants you a non-exclusive right to make us you have purchased."),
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
          _buildHeadingText("Additional Policy "),
          _buildText("By visiting or taking action, you confirm that you are in agreement with and bound by the terms outlined below. These terms apply to the website, emails, or any other communication."),
        ],
      ),
    );
  }

  _buildHeadingText(String text){
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 8.0.dw),
      child: Text(text,style: TextStyle(
        fontSize: 22.dw,
        fontWeight: FontWeight.bold
      ),),
    );
  }
  
  _buildSubHeadingText(String text){
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 10.dw),
      child: Text(text,style: TextStyle(fontSize: 18.dw,fontWeight: FontWeight.w600),),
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
}
