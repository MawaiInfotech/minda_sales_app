import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../routes/app_routes.dart';
import '../themes/app_colors.dart';

class SignupLayerThree extends StatefulWidget {
  const SignupLayerThree({super.key});

  @override
  State<SignupLayerThree> createState() => _SignupLayerThreeState();
}

class _SignupLayerThreeState extends State<SignupLayerThree> {

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController pinController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    bool remember = false;

    return Container(
      padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.width * 0.15, right: 30.dw),
      width: MediaQuery.of(context).size.width,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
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
            Center(
              child: Container(
                width: 100.dw,
                height: 50.dh,
                margin: EdgeInsets.only(top: 20.dh),
                decoration:  BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30.dw),
                      bottomRight: Radius.circular(30.dw)),
                ),
                child: Center(
                  child: Text(
                    'Sign Up',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.dw,
                        fontFamily: 'Poppins-Medium',
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20.dh,
            ),
            Container(
              height: 0.2.dh,
              width: double.infinity,
              color: Colors.black,
            ),
            SizedBox(
              height: 30.dh,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have account ?  ",style: TextStyle(fontSize: 17.dw,fontWeight: FontWeight.w500),),
                InkWell(
                    onTap: (){
                      Navigator.pushNamed(context, AppRoutes.loginPage2);
                    },
                    child: Text("Login",style: TextStyle(fontSize: 17.dw,color: AppColors.blue,fontWeight: FontWeight.w500),)),
              ],),

          ],
        ),
      ),
    );
  }

  _buildTextField(String hintText,IconData icon,TextEditingController controller){
    return TextField(
      controller: controller,
      decoration: InputDecoration(

       prefixIcon:  Icon(icon,color: AppColors.grey.shade700,size: 20.dw,),
        hintText: hintText,
        hintStyle:  TextStyle(color: AppColors.grey,fontSize: 16.dw),
      ),
    );
  }
}
