import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../routes/app_routes.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController pinController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final SizedBox _sizeBox = SizedBox(height: 20.dh,);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height*1,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/bg1.jpg"), fit: BoxFit.fill)),
          padding: EdgeInsets.only(top: 10.0.dh),
          child: SingleChildScrollView(
            child: Column(
             // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/mindaIcon.png",
                  scale: 2.5,
                ),
                _buildFormCard(),
                _sizeBox,
              ],
            ),
          ),
        ));
  }
  _buildFormCard(){
    return Padding(
      padding: EdgeInsets.all(10.0.dw),
      child: Card(
        elevation: 10.dw,
        child: Padding(
          padding: EdgeInsets.all(15.dw),
          child: Column(
            children: [
              SizedBox(
                height: 20.dh,
              ),
              _buildTextField("Enter your name", Icons.person,nameController),
              SizedBox(height: 10.dw,),
              _buildTextField("Enter your email", Icons.email,emailController),
              SizedBox(height: 10.dw,),
              _buildTextField("Enter your mobile no", Icons.phone_android,mobileNoController),
              SizedBox(height: 10.dw,),
              _buildTextField("Enter your address", Icons.location_city,addressController),
              SizedBox(height: 10.dw,),
              _buildTextField("Enter your pin code", Icons.pin,pinController),
              SizedBox(height: 10.dw,),
              _buildTextField("Enter your password", Icons.key,passwordController),
              SizedBox(height: 20.dw,),
              Align(
                alignment: Alignment.topRight,
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(
                      color: AppColors.black,
                      fontSize: 17.dw,
                      fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 20.dh,
              ),
              Container(
                height: 50.dh,
                //width: 300.dw,
                decoration: BoxDecoration(
                    color: AppColors.darkOrange,
                    borderRadius: BorderRadius.circular(5.dw)),
                child: Center(
                  child: Text(
                    "Login",
                    style: TextStyle(
                        color: AppColors.white, fontSize: 20.dw),
                  ),
                ),
              ),
              SizedBox(
                height: 30.dh,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have account? ",
                    style: TextStyle(fontSize: 17.dw),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.loginPage);
                    },
                    child: Text(
                      " Login  ",
                      style: TextStyle(
                          color: AppColors.darkOrange,
                          fontWeight: FontWeight.bold,
                          fontSize: 17.dw),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  _buildTextField(String hintText,IconData icon, TextEditingController controller){
    return  SizedBox(
      height: 50.dh,
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              color: AppColors.grey,
              fontSize: 16.dw,
            ),
            contentPadding: EdgeInsets.all(5.dw),
            enabledBorder: _border(),
            focusedBorder: _border(),
            prefixIcon: Icon(
              icon,
              color: AppColors.grey,
              size: 20.dw,
            )),
      ),
    );
  }


  _border(){
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide:
        BorderSide(color: AppColors.orange.shade300));
  }
}
