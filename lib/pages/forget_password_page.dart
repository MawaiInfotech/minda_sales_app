import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {

  TextEditingController userCodeController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
    );
  }

  _buildBody(){
    return SingleChildScrollView(
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        height: MediaQuery.of(context).size.height*1,
        decoration: BoxDecoration(gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.orangeShade100,
              AppColors.lightBlue,

            ])),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildLogoImage(),
            SizedBox(height: 50.dh,),
            _buildFormContainer()
          ],
        ),
      ),
    );
  }

  _buildLogoImage(){
    return  Image.asset(
      "assets/images/mindaIcon.png",
      alignment: Alignment.topCenter,
      scale: 4,
    );
  }

  _buildFormContainer(){
    return Padding(
      padding:  EdgeInsets.all(20.0.dw),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.dw),
        ),
        child: Padding(
          padding:  EdgeInsets.all(15.0.dw),
          child: Column(
            children: [
              _buildHeadingText(),
              _buildTextField(Icons.person, "Enter User Code", false, userCodeController),
              SizedBox(height: 15.dh,),
              _buildTextField(Icons.key, "Enter new password", true, passwordController),
              buildSubmitContainer()
            ],
          ),
        ),
      ),
    );
  }

  _buildHeadingText(){
    return Padding(
      padding: EdgeInsets.only(bottom: 20.0.dh),
      child: Text("Forgot Password ",style: TextStyle(fontSize: 22.dw,fontWeight: FontWeight.bold),),
    );
  }

  _buildTextField(IconData icon, String hintText, bool isPassword,TextEditingController controller) {
    return Padding(
      padding:  EdgeInsets.only(bottom: 8.0.dh),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: AppColors.black,
            ),
            enabledBorder: _border(),
            focusedBorder: _border(),
            contentPadding:  EdgeInsets.all(10.dw),
            hintText: hintText,
            hintStyle:  TextStyle(fontSize: 16.dw, color: AppColors.grey)),
      ),
    );
  }

  Widget buildSubmitContainer() {
    return Container(
      height: 60.dh,
      margin: EdgeInsets.only(top: 10.dh),
    //  padding: EdgeInsets.symmetric(horizontal: 20.dw),
      decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [
                AppColors.orangeShade200,
                AppColors.red.shade400
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(10.dw),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(.3),
              spreadRadius: 1.dw,
              blurRadius: 5.dw,
              //  offset: const Offset(1, 2)
            )
          ]
      ),
      child:ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.loginPage);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          elevation: 0
        ),
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20.0.dw),
          child: Text("Update Password",style: TextStyle(
          color: AppColors.black,fontSize: 18.dw,
            fontWeight: FontWeight.bold
      ),),
        ),),
    );
  }

  _border(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.grey, width: 2.dw),
        borderRadius: BorderRadius.circular(35.dw));
  }
}
