import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:minda_sales/routes/app_routes.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  bool isSignupScreen = false;
  bool isRememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: ScreenSizeConfig.getFullWidth,
        decoration: BoxDecoration(gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
              AppColors.orangeShade100,
              AppColors.lightBlue
            ])),
        child: Stack(
          children: [
            buildBottomHalfContainer(true),
            AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              //  top: 40,
                child: Column(
                  //mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 60.dh,),
                    Image.asset(
                      "assets/images/mindaIcon.png",
                      alignment: Alignment.topCenter,
                      scale: 2.dw,
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      padding: EdgeInsets.only(left: 20.dw, right: 20.dw, top: 20.dh, bottom: 40.dh),
                      margin: EdgeInsets.symmetric(horizontal: 20.dh),
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(20.dw),
                          boxShadow: [
                            BoxShadow(
                                color: AppColors.black.withOpacity(0.3),
                                blurRadius: 15.dw,
                                spreadRadius: 5.dw),
                          ]),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isSignupScreen = false;
                                    });
                                  },
                                  child: Column(
                                    children: [
                                      Text(
                                        'LOGIN',
                                        style: TextStyle(
                                            fontSize: 20.dw,
                                            fontWeight: FontWeight.bold,
                                            color: !isSignupScreen
                                                ? AppColors.blue
                                                : AppColors.grey),
                                      ),
                                      if (!isSignupScreen)
                                        Container(
                                          margin: EdgeInsets.only(top: 5.dw),
                                          height: 3,
                                          width: 55,
                                          color: AppColors.orange,
                                        )
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isSignupScreen = true;
                                    });
                                  },
                                  child: Column(
                                    children: [
                                      Text(
                                        'SIGNUP',
                                        style: GoogleFonts.inter(
                                            fontSize: 20.dw,
                                            fontWeight: FontWeight.bold,
                                            color: isSignupScreen
                                                ? AppColors.blue
                                                : AppColors.grey),
                                      ),
                                      if (isSignupScreen)
                                        Container(
                                          margin: EdgeInsets.only(top: 5.dw),
                                          height: 3.dw,
                                          width: 70.dw,
                                          color: AppColors.orange,
                                        )
                                    ],
                                  ),
                                )
                              ],
                            ),
                            if (!isSignupScreen) buildSignInScreen(),
                            if (isSignupScreen) buildSignupSection(),
                          ],
                        ),
                      ),
                    ),
                  ],
                )),
            buildBottomHalfContainer(false),
          ],
        ),
      ),
    );
  }

  Widget buildBottomHalfContainer(bool showShadow) {
    return AnimatedPositioned(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        top: isSignupScreen ? 555.dw : 500.dw,
        left: 0.dw,
        right: 0.dw,
        child: Center(
          child: Container(
            height: 80,
            width: 80,
            padding: EdgeInsets.all(15.dw),
            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(60.dw)),
            child: !showShadow
                ? Container(
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              AppColors.orangeShade200,
                              AppColors.red.shade400
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight),
                        borderRadius: BorderRadius.circular(60.dw),
                        boxShadow: [
                          if (showShadow)
                            BoxShadow(
                                color: AppColors.black.withOpacity(.3),
                                spreadRadius: 1.5.dw,
                                blurRadius: 10,
                                offset: const Offset(1, 2))
                        ]
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.navigationPage);
                      },
                      icon: Icon(
                        Icons.arrow_forward,
                        color: AppColors.white,
                        size: 35.dw,
                      ),
                    ),
                  )
                : const Center(),
          ),
        ));
  }

  buildSignupSection() {
    return Container(
      height: 250.dh,
      margin: EdgeInsets.only(top: 25.dw),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildTextField(Icons.person_outline, 'User Name', false),
          buildTextField(Icons.person, 'User Code', false),
          buildTextField(Icons.key_outlined, 'password', false),
        ],
      ),
    );
  }

  Container buildSignInScreen() {
    return Container(
      margin:  EdgeInsets.only(top: 20.dw),
      child: Column(
        children: [
          buildTextField(
            Icons.person,
            'Enter user code',
            false,
          ),
          SizedBox(
            height: 10.dh,
          ),
          buildTextField(
            Icons.lock_outline,
            '********',
            true,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Checkbox(
                      value: isRememberMe,
                      onChanged: (value) {
                        setState(() {
                          isRememberMe = !isRememberMe;
                        });
                      }),
                  Text(
                    'Remember me',
                    style: TextStyle(fontSize: 14.dw, color: AppColors.black),
                  )
                ],
              ),
              TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(fontSize: 14.dw, color: AppColors.blue),
                  ))
            ],
          )
        ],
      ),
    );
  }
}

Widget buildTextField(
  IconData icon,
  String hintText,
  bool isPassword,
) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8.0),
    child: TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
          prefixIcon: Icon(
            icon,
            color: AppColors.black,
          ),
          enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.grey, width: 2),
              borderRadius: BorderRadius.circular(35)),
          focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.grey, width: 2),
              borderRadius: BorderRadius.circular(35)),
          contentPadding: const EdgeInsets.all(10),
          hintText: hintText,
          hintStyle: const TextStyle(fontSize: 16, color: AppColors.grey)),
    ),
  );
}
