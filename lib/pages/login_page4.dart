import 'package:flutter/material.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../routes/app_routes.dart';

class LoginPage4 extends StatefulWidget {
  const LoginPage4({super.key});

  @override
  State<LoginPage4> createState() => _LoginPage4State();
}

class _LoginPage4State extends State<LoginPage4> {

   List<Color> signInGradients = [
    AppColors.blueShade1,
    AppColors.blueShade2,
  ];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.grey.shade100,
      body: Column(
        children: [
          Stack(
            children:[
              ClipPath(
                clipper: TopWaveClipper(),
                child: Container(
                  decoration:  BoxDecoration(
                    gradient: LinearGradient(
                        colors: signInGradients,
                        begin: Alignment.topLeft,
                        end: Alignment.center),
                  ),
                  height: MediaQuery.of(context).size.height / 2.5,
                ),
              ),
              Positioned(top:160.dh,right:40.dw,child: Image.asset("assets/images/mindaIcon.png",scale: 2.5,))
            ],

          ),
          Expanded(
            child: Stack(
              children: [
                Positioned(bottom: 0,
                  //  right: 0,
                  child: Transform.translate(
                    offset:  Offset(200.0.dw, 170.0.dw),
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
                    offset:  Offset(-100.0.dw, 150.0.dw),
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
                    offset:  Offset(50.0, 200.0.dw),
                    child:  Material(
                      color: AppColors.blueShade5,
                      shape: CircleBorder(side: BorderSide(color: AppColors.white, width: 15.0.dw)),
                      child: Padding(padding: EdgeInsets.all(140.dw)),
                    ),
                  ),
                ),
                Padding(
                  padding:  EdgeInsets.only(right: 30.dw),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                         Card(
                          elevation: 10.0.dw,
                          color: AppColors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(30.0.dw))),
                          child: Padding(
                            padding: EdgeInsets.only(left: 20.0.dw, right: 20.0.dw, top: 20.0.dw, bottom: 20.0.dw),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildTextField("Enter your user code", Icons.person),
                                 SizedBox(height: 10.dw,),
                                _buildTextField("Enter your password", Icons.key),
                                SizedBox(height: 20.dh,),
                                _buildLoginButton(),
                                SizedBox(height: 20.dw,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text("Don't have an account ?  ",style: TextStyle(fontSize: 18.dw,fontWeight: FontWeight.bold),),
                                    InkWell(
                                      onTap: (){
                                        Navigator.pushNamed(context, AppRoutes.signupPage4);
                                      },
                                        child: Text("Sign Up ",style: TextStyle(fontSize: 18.dw,color: AppColors.blue,fontWeight: FontWeight.bold),)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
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

  _buildTextField(String hintText, IconData icon){
    return TextField(
      decoration: InputDecoration(
          prefixIcon:  Icon(icon,color: AppColors.grey.shade700,),
         // border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextStyle(color: AppColors.grey, fontSize: 18.dw),
        contentPadding: EdgeInsets.all(10.dw),
        enabledBorder: _border(),
        focusedBorder: _border()
      ),
    );
  }

  _buildLoginButton(){
    return Align(
      alignment: Alignment.center,
      child: Container(
        width: 170.dw,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          gradient: LinearGradient(
            colors: signInGradients
          )
        ),
        child: ElevatedButton(onPressed: (){},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(10.dw))
            ),
            child: Center(
              child: Padding(
                padding:  EdgeInsets.symmetric(vertical: 12.0.dw),
                child: const Text("Login",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              ),
            )
        ),
      ),
    );
  }

  _border() => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.dw),
      borderSide: BorderSide(width: 1.dw, color: AppColors.blueShade4,));
}

class TopWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // This is where we decide what part of our image is going to be visible.
    var path = Path();
    path.lineTo(0.0, size.height);

    //creating first curve near bottom left corner
    var firstControlPoint = Offset(size.width / 7, size.height - 30);
    var firstEndPoint = Offset(size.width / 6, size.height / 1.5);

    path.quadraticBezierTo(firstControlPoint.dx, firstControlPoint.dy,
        firstEndPoint.dx, firstEndPoint.dy);

    //creating second curve near center
    var secondControlPoint = Offset(size.width / 5, size.height / 4);
    var secondEndPoint = Offset(size.width / 1.5, size.height / 5);

    path.quadraticBezierTo(secondControlPoint.dx, secondControlPoint.dy,
        secondEndPoint.dx, secondEndPoint.dy);

    //creating third curve near top right corner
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


