import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../routes/app_routes.dart';
import '../themes/app_colors.dart';

class SignupPage4 extends StatefulWidget {
  const SignupPage4({super.key});

  @override
  State<SignupPage4> createState() => _SignupPage4State();
}

class _SignupPage4State extends State<SignupPage4> {

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController pinController = TextEditingController();
  TextEditingController passwordController = TextEditingController();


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
                  height: MediaQuery.of(context).size.height / 4,
                ),
              ),
              Positioned(top:60.dh,right:30.dw,child: Image.asset("assets/images/mindaIcon.png",scale: 2.5,))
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
                                SizedBox(height: 20.dh,),
                                _buildLoginButton(),
                                SizedBox(height: 20.dw,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text("Already have account ?  ",style: TextStyle(fontSize: 18.dw,fontWeight: FontWeight.bold),),
                                    InkWell(
                                        onTap: (){
                                          Navigator.pushNamed(context, AppRoutes.loginPage4);
                                        },
                                        child: Text("Login ",style: TextStyle(fontSize: 18.dw,color: AppColors.blue,fontWeight: FontWeight.bold),)),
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
  _buildTextField(String hintText, IconData icon,TextEditingController controller){
    return TextField(
      controller:  controller,
      decoration: InputDecoration(
          prefixIcon:  Icon(icon,color: AppColors.grey.shade700,size: 25.dw,),
          // border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextStyle(color: AppColors.grey, fontSize: 15.dw),
          contentPadding: EdgeInsets.all(5.dw),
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
                child: const Text("Sign Up",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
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
    var secondEndPoint = Offset(size.width / 1.5, size.height / 6);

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
