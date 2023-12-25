import 'package:flutter/material.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../routes/app_routes.dart';

class SignupPage1 extends StatefulWidget {
  const SignupPage1({super.key});

  @override
  State<SignupPage1> createState() => _SignupPage1State();
}

class _SignupPage1State extends State<SignupPage1> {

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController pinController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/login1.png",),
                  fit: BoxFit.fill
              )
          ),
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 20.0.dw),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: 100.dh,),
                Center(child: Image.asset("assets/images/mindaIcon.png",alignment: Alignment.center,scale: 2.5,)),
                Card(
                  elevation: 10.dw,
                  child: Padding(
                    padding:  EdgeInsets.only(top:20.dw,left: 20.dw,right: 20,bottom: 20.dh),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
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
                        Container(
                          alignment: Alignment.topRight,
                          padding:  EdgeInsets.only(right: 20.dw),
                          child:  Text("Forgot Password?",style: TextStyle(
                              color: AppColors.blue,
                              fontWeight: FontWeight.bold,
                              fontSize: 18.dw
                          ),),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 60.dh,
                  width: 250.dw,

                  child: CustomPaint(
                    painter: CustomShape(),
                    child:  Center(
                      child: Text("Sign Up",style: TextStyle(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 25.dw
                      ),),
                    ),
                  ),
                ),
                SizedBox(height:30.dh),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have account? ",style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 20.dw
                    ),),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.loginPage1);
                      },
                      child: Text(" Login",style: TextStyle(
                          color: AppColors.darkOrange,
                          fontWeight: FontWeight.bold,
                          fontSize: 20.dw
                      ),),
                    ),
                  ],
                ),
                SizedBox(height: 20.dw,),

              ],
            ),
          ),
        ),
      ),
    );
  }

  _buildTextField(String hintText, IconData icon, TextEditingController controller){
    return  SizedBox(
      height: 50.dh,
      child: TextFormField(
        controller: controller,
        decoration:  InputDecoration(
            prefixIcon: Icon(icon,size: 20.dw,color: AppColors.grey.shade700,),
            hintText: hintText,
            contentPadding: EdgeInsets.all(0.dw),
            hintStyle: TextStyle(
                color: AppColors.grey,
                fontSize: 16.dw,
                fontWeight: FontWeight.w500
            ),
            enabledBorder: _border(),
            focusedBorder: _border()
        ),
      ),
    );
  }

  _border(){
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.dw),
        borderSide: BorderSide(
            color: AppColors.blue,
            width: 0.5.dw
        )
    );
  }
}

class CustomShape extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    paint.color = AppColors.blue;
    paint.style = PaintingStyle.fill;
    paint.strokeWidth = 1;
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.cubicTo(size.width * 0, size.height * 1, size.width * 0.25, size.height * 0.2, size.width * 0.3, 0);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
