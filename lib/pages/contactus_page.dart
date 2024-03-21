import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

import '../themes/app_colors.dart';

class ContactUsPage extends StatefulWidget {
  const ContactUsPage({super.key});

  @override
  State<ContactUsPage> createState() => _ContactUsPageState();
}

class _ContactUsPageState extends State<ContactUsPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppTopBar("Contact Us"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildBoldHeadingText("Contact Us"),
          _buildDetailsRow(),
          _buildTextField("Enter Name...", nameController),
          _buildTextField("Enter Email...", emailController),
          _buildDetailsTextField(),
          _buildSubmit()
        ],
      ),
    );
  }

  _buildBoldHeadingText(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 8.dw,
      ),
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

  _buildDetailsRow() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.0.dw, horizontal: 10.dw),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                "assets/images/phone.png",
                scale: 33.dw,
              ),
              SizedBox(
                width: 10.dw,
              ),
              Flexible(
                  child: Text(
                "9001529900",
                style: TextStyle(fontSize: 14.dw),
              ))
            ],
          ),
          SizedBox(
            height: 20.dh,
          ),
          Row(
            children: [
              Image.asset(
                "assets/images/email.png",
                scale: 33.dw,
              ),
              SizedBox(
                width: 10.dw,
              ),
              Flexible(
                child: Text(
                  "mindasilca@gmail.com",
                  style: TextStyle(fontSize: 14.dw),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20.dh,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                "assets/images/location.png",
                scale: 25,
              ),
              SizedBox(
                width: 10.dw,
              ),
              Flexible(
                child: Text(
                  "A-164, Sec 63, Mawai Infotech PVT LTD Noida 201012 UP",
                  style: TextStyle(fontSize: 14.dw),
                ),
              ),
            ],
          ),
          SizedBox(
            width: 20.dw,
          ),
        ],
      ),
    );
  }

  _buildTextField(String hintText, TextEditingController controller) {
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.symmetric(horizontal: 10.dw, vertical: 10.dw),
      padding: EdgeInsets.all(1.5.dw),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.dw),
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [AppColors.blue, AppColors.orangeShade300],
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw), color: AppColors.white),
        child: TextField(
          controller: controller,
          style: TextStyle(fontSize: 14.dw),
          decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(fontSize: 14.dw),
              contentPadding: EdgeInsets.symmetric(horizontal: 10.dw),
              border: InputBorder.none),
        ),
      ),
    );
  }

  _buildDetailsTextField() {
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
      padding: EdgeInsets.all(1.5.dw),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                AppColors.blue,
                AppColors.orangeShade300,
              ])),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw), color: AppColors.white),
        child: TextField(
          maxLines: 3,
          controller: messageController,
          decoration: InputDecoration(
              hintText: "Type message here.......",
              hintStyle: TextStyle(fontSize: 14.dw),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(10.dw)),
        ),
      ),
    );
  }

  _buildSubmit() {
    return Padding(
      padding: EdgeInsets.all(10.dw),
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(),
          onPressed: () {},
          child: const Center(child: Text("Submit"))),
    );
  }
}
