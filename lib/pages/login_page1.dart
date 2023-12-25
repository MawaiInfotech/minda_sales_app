import 'package:flutter/material.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../routes/app_routes.dart';

class LoginPage1 extends StatelessWidget {
  const LoginPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height*1,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/login.png",),
                  fit: BoxFit.fill
                )
              ),
            ),
            Positioned(
                top: 130.dh,
                left: 10.dw,
                right: 10.dw,
                child: Image.asset("assets/images/mindaIcon.png",alignment: Alignment.center,scale: 2.5,)),
            Positioned(
              top: MediaQuery.of(context).size.height*0.35,
              left: 20.dw,
              right: 20.dw,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Card(
                    elevation: 10.dw,
                    child: Padding(
                      padding:  EdgeInsets.only(top: 20.dh,left: 10.dw,right: 10,bottom: 30.dh),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("User Code",style: TextStyle(color: Colors.black,fontSize: 20.dw,fontWeight: FontWeight.bold),),
                          SizedBox(height: 5.dh,),
                          TextFormField(
                            decoration:  InputDecoration(
                                prefixIcon: Icon(Icons.person,size: 25.dw,color: AppColors.grey.shade700,),
                                hintText: "Enter your User Code",
                                contentPadding: EdgeInsets.all(10.dw),
                                hintStyle: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 20.dw,
                                    fontWeight: FontWeight.w500
                                ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.dw),
                                borderSide: BorderSide(
                                  color: AppColors.blue,
                                  width: 1.dw
                                )
                              ),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5.dw),
                                    borderSide: BorderSide(
                                      color: AppColors.blue,
                                      width: 1.dw
                                    )
                                )
                            ),
                          ),
                           SizedBox(height: 15.dh,),
                          Text("Password",style: TextStyle(color: Colors.black,fontSize: 20.dw,fontWeight: FontWeight.bold),),
                          SizedBox(height: 5.dh,),
                          TextFormField(
                            decoration:  InputDecoration(
                                prefixIcon: Icon(Icons.lock,size: 25.dw,color: AppColors.grey.shade700,),
                                hintText: "Enter your Password",
                                hintStyle: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 20.dw,
                                    fontWeight: FontWeight.w500
                                ),
                                contentPadding: EdgeInsets.all(10.dw),
                                enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5.dw),
                                    borderSide: BorderSide(
                                      color: AppColors.blue,
                                      width: 1.dw
                                    )
                                ),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5.dw),
                                    borderSide: BorderSide(
                                      color: AppColors.blue,
                                      width: 1.dw
                                    )
                                )
                            ),
                          ),
                          SizedBox(height: 20.dh,),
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
                        child: Text("Login",style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 25.dw
                        ),),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
                bottom: 100.dh,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Text("Don't have an account? ",style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 20.dw
                    ),),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.signupPage1);
                      },
                      child: Text(" Sign Up",style: TextStyle(
                          color: AppColors.darkOrange,
                          fontWeight: FontWeight.bold,
                          fontSize: 20.dw
                      ),),
                    ),
                  ],
                ))
          ],
        ),
      ),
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
