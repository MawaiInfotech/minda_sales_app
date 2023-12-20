import 'package:flutter/material.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

class LoginPage4 extends StatelessWidget {
  const LoginPage4({super.key});

  @override
  Widget build(BuildContext context) {

    const List<Color> signInGradients = [
      AppColors.blueShade1,
      AppColors.blueShade2,
    ];
    return Scaffold(
      backgroundColor: AppColors.grey.shade100,
      body: Column(
        children: [
          Stack(
            children:[
              ClipPath(
                clipper: TopWaveClipper(),
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        colors: signInGradients,
                        begin: Alignment.topLeft,
                        end: Alignment.center),
                  ),
                  height: MediaQuery.of(context).size.height / 2.5,
                ),
              ),
              Positioned(top:170.dh,right:50.dw,child: Image.asset("assets/images/minda.png"))
            ],

          ),
          Expanded(
            child: Stack(
              children: [

                Positioned(bottom: 0,
                  //  right: 0,
                  child: Transform.translate(
                    offset:  Offset(200.0.dw, 100.0.dw),
                    child:  Material(
                      color: AppColors.blueShade3,
                      shape: CircleBorder(side: BorderSide(color: AppColors.white, width: 15.0.dw)),
                      child: Padding(padding: EdgeInsets.all(140.dw)),
                    ),
                  ),
                ),
                Positioned(bottom: 0,
                  left: 0,
                  child: Transform.translate(
                    offset:  Offset(-100.0.dw, 80.0.dw),
                    child:  Material(
                      color: AppColors.blueShade4,
                      shape: CircleBorder(side: BorderSide(color: AppColors.white, width: 15.0.dw)),
                      child: Padding(padding: EdgeInsets.all(140.dw)),
                    ),
                  ),
                ),
                Positioned(bottom: 0,
                  left: 0,
                  child: Transform.translate(
                    offset:  Offset(0.0, 180.0.dw),
                    child:  Material(
                      color: AppColors.blueShade5,
                      shape: CircleBorder(side: BorderSide(color: AppColors.white, width: 15.0.dw)),
                      child: Padding(padding: EdgeInsets.all(140.dw)),
                    ),
                  ),
                ),
                Padding(
                  padding:  EdgeInsets.only(top:20.dh,right: 30.dw),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                         Material(
                          elevation: 10.0.dw,
                          color: AppColors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(30.0.dw))),
                          child: Padding(
                            padding: EdgeInsets.only(left: 40.0.dw, right: 20.0.dw, top: 10.0.dw, bottom: 10.0.dw),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextField(
                                  decoration: InputDecoration(
                                      prefixIcon: const Icon(Icons.email_outlined,color: AppColors.grey,),
                                      border: InputBorder.none,
                                      hintText: "Enter your email here...",
                                      hintStyle: TextStyle(color: AppColors.grey, fontSize: 16.dw)),
                                ),
                                TextField(
                                  decoration: InputDecoration(
                                      prefixIcon: const Icon(Icons.key,color: AppColors.grey,),
                                      border: InputBorder.none,
                                      hintText: "Enter your password",
                                      hintStyle: TextStyle(color: AppColors.grey, fontSize: 16.dw)),
                                ),
                              ],
                            ),
                          ),
                        ),
                         SizedBox(height: 20.dh,),
                        Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 20.0.dw),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                               Text("LOG IN",style: TextStyle(color: AppColors.blue,fontSize: 25.dw,fontWeight: FontWeight.bold),),
                              Container(
                                  padding:  EdgeInsets.all(15.dw),
                                  decoration: const ShapeDecoration(
                                    shape: CircleBorder(),
                                    gradient: LinearGradient(
                                        colors: signInGradients,
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight),),
                                  child:  Icon(Icons.arrow_forward,color: AppColors.white,size: 40.dw,)
                              )
                            ],
                          ),
                        ),
                         SizedBox(height: 20.dh,),
                         Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don't have an account ?  ",style: TextStyle(fontSize: 18.dw),),
                            Text("Sign Up ",style: TextStyle(fontSize: 18.dw,color: AppColors.blue),),
                          ],)
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TopWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // This is where we decide what part of our image is going to be visible.
    var path = Path();
    path.lineTo(0.0, size.height);

    //creating first curver near bottom left corner
    var firstControlPoint = Offset(size.width / 7, size.height - 30);
    var firstEndPoint = Offset(size.width / 6, size.height / 1.5);

    path.quadraticBezierTo(firstControlPoint.dx, firstControlPoint.dy,
        firstEndPoint.dx, firstEndPoint.dy);

    //creating second curver near center
    var secondControlPoint = Offset(size.width / 5, size.height / 4);
    var secondEndPoint = Offset(size.width / 1.5, size.height / 5);

    path.quadraticBezierTo(secondControlPoint.dx, secondControlPoint.dy,
        secondEndPoint.dx, secondEndPoint.dy);

    //creating third curver near top right corner
    var thirdControlPoint = Offset(size.width - (size.width / 9), size.height / 6);
    var thirdEndPoint = Offset(size.width, 0.0);

    path.quadraticBezierTo(thirdControlPoint.dx, thirdControlPoint.dy,
        thirdEndPoint.dx, thirdEndPoint.dy);

    ///move to top right corner
    path.lineTo(size.width, 0.0);

    ///finally close the path by reaching start point from top right corner
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    // TODO: implement shouldReclip
    throw UnimplementedError();
  }
}


