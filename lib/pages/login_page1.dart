import 'package:flutter/material.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

class LoginPage1 extends StatelessWidget {
  const LoginPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(height: MediaQuery.of(context).size.height*1,),
            Positioned(
              top: -180.dh,
              left: -100.dw,
              child: Container(
                height: 400.dh,
                width: 400.dw,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [
                      AppColors.red,
                      AppColors.orange,
                      // Colors.white
                    ])
                ),
              ),
            ),
             Positioned(
              top:80.dh,
              left: 70.dw,
              child: Text("LOGIN",style: TextStyle(
                  color: AppColors.white,
                  fontSize: 30.dw,
                  fontWeight: FontWeight.w500
              ),),
            ),
            Positioned(
                top: MediaQuery.of(context).size.height*0.29,
                left: 100.dw,
                right: 100.dw,
                child: Image.asset("assets/images/minda.png",alignment: Alignment.center,)),
            Positioned(
              top: MediaQuery.of(context).size.height*0.4,
              left: 20.dw,
              right: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Card(
                    elevation: 10.dw,
                    child: Container(
                      //   width: double.infinity,
                      padding:  EdgeInsets.only(top: 20.dh,left: 20.dw,bottom: 40.dh),
                      decoration:  BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(5.dw)
                      ),
                      child: Column(
                        children: [
                          TextFormField(
                            decoration:  InputDecoration(
                                prefixIcon: Icon(Icons.person,size: 25.dw,color: Colors.black,),
                                hintText: "Username",
                                hintStyle: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 20.dw,
                                    fontWeight: FontWeight.w500
                                )
                            ),
                          ),
                           SizedBox(height: 15.dh,),
                          TextFormField(
                            decoration:  InputDecoration(
                                prefixIcon: Icon(Icons.lock,size: 25.dw,color: AppColors.black,),
                                hintText: "Password",
                                hintStyle: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 20.dw,
                                    fontWeight: FontWeight.w500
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
                                fontSize: 15.dw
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
                bottom: 20.dh,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Text("Don't have an account? ",style: TextStyle(
                        color: AppColors.grey,
                        fontWeight: FontWeight.w500,
                        fontSize: 18.dw
                    ),),
                    Text("Sign Up",style: TextStyle(
                        color: AppColors.darkOrange,
                        fontWeight: FontWeight.bold,
                        fontSize: 18.dw
                    ),),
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
    paint.color = AppColors.darkOrange;
    paint.style = PaintingStyle.fill;
    paint.strokeWidth = 1;
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.cubicTo(size.width * 0, size.height * 1, size.width * 0.25,
        size.height * 0.2, size.width * 0.3, 0);


    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
