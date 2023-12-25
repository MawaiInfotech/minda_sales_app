import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

class LoginPage3 extends StatefulWidget {
  const LoginPage3({Key? key}) : super(key: key);

  @override
  State<LoginPage3> createState() => _LoginPage3State();
}

class _LoginPage3State extends State<LoginPage3> {
  bool isMale=true;
  bool isSignupScreen= true;
  bool isRememberMe=false;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Container(
        decoration:  BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
            AppColors.orange.shade100,
           // AppColors.backgroundColor,
            AppColors.lightBlue
          ])
        ),
        child: Stack(
          children: [
            buildBottomHalfContainer(true),
            AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                top: 120,
                child: Column(
                  children: [
                    Image.asset("assets/images/mindaIcon.png",alignment: Alignment.center,scale: 2.5,),
                    const SizedBox(height: 40,),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,

                      padding:  const EdgeInsets.only(left:20,right: 20,top: 20,bottom: 40),
                      width: MediaQuery.of(context).size.width-40,
                      margin:  const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                                color: AppColors.black.withOpacity(0.3),
                                blurRadius: 15,
                                spreadRadius: 5
                            ),
                          ]
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isSignupScreen=false;
                                    });
                                  },
                                  child: Column(
                                    children: [
                                      Text('LOGIN',
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: !isSignupScreen? AppColors.blue :AppColors.grey
                                        ),
                                      ),
                                      if(!isSignupScreen)
                                        Container(
                                          margin:  const EdgeInsets.only(top: 5),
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
                                      isSignupScreen=true;
                                    });
                                  },
                                  child: Column(
                                    children: [
                                      Text('SIGNUP',
                                        style: GoogleFonts.inter(
                                            fontSize: 19,
                                            fontWeight: FontWeight.bold,
                                            color: isSignupScreen? AppColors.blue : AppColors.grey
                                        ),
                                      ),
                                      if(isSignupScreen)
                                        Container(
                                          margin:  const EdgeInsets.only(top: 5),
                                          height: 3,
                                          width: 70,
                                          color: AppColors.orange,
                                        )
                                    ],
                                  ),
                                )
                              ],
                            ),

                            if(isSignupScreen) buildSignupSection(),
                            if(!isSignupScreen) buildSignInScreen(),

                          ],
                        ),
                      ),
                    ),
                  ],
                )
            ),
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
        top: isSignupScreen ? 560
            : 535,
        left: 0,
        right: 0,
        child: Center(
          child: Container(
            height: 90,
            width: 90,
            padding:  const EdgeInsets.all(15),
            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(50)
            ),
            child: !showShadow ? Container(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [AppColors.orange.shade200,AppColors.red.shade400],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight
                  ),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    if(showShadow)
                      BoxShadow(
                          color: AppColors.black.withOpacity(.3),
                          spreadRadius: 1.5,
                          blurRadius: 10,
                          offset: const Offset(1,2)
                      )
                  ]
              ),
              child:  const Icon(Icons.arrow_forward,color: AppColors.white,size: 35,),
            ) : const Center(),
          ),
        )
    );
  }

  buildSignupSection() {
    return Container(
      margin:  const EdgeInsets.only(top: 25),
      child: Column(
        children: [

          buildTextField(Icons.person_outline,'User Name',false,false),
          const SizedBox(height: 10,),
          buildTextField(Icons.email_outlined,'User Code',false,false),
          const SizedBox(height: 10,),
          buildTextField(Icons.key_outlined,'password',false,false),

        ],
      ),
    );
  }

  Container  buildSignInScreen() {
    return Container(
      margin:  const EdgeInsets.only(top: 20),
      child: Column(
        children: [
          buildTextField(Icons.mail_outline, 'Enter user code', false, true),
          const SizedBox(height: 10,),
          buildTextField(Icons.lock_outline, '********', true, false),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween ,
            children: [
              Row(
                children: [
                  Checkbox(
                      value: isRememberMe,
                      onChanged: (value){
                        setState(() {
                          isRememberMe= !isRememberMe;
                        });
                      }
                  ),
                   const Text('Remember me',style: TextStyle(
                      fontSize: 13,color: AppColors.black
                  ),)
                ],
              ),
              TextButton(
                  onPressed: (){},
                  child:  const Text("Forgot Password?",style: TextStyle(
                      fontSize: 13,
                      color: AppColors.blue
                  ),)
              )
            ],
          )
        ],
      ),
    );
  }
}

Widget buildTextField(
    IconData icon, String hintText, bool isPassword, bool isEmail
    ) {
  return Padding(
    padding:  const EdgeInsets.only(bottom: 8.0),
    child: TextField(
      obscureText: isPassword,
      keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.text,
      decoration: InputDecoration(
          prefixIcon:  Icon(icon,color: AppColors.black,),
          enabledBorder: OutlineInputBorder(
              borderSide:  const BorderSide(color: AppColors.grey,width:2),
              borderRadius: BorderRadius.circular(35)
          ),
          focusedBorder: OutlineInputBorder(
              borderSide:  const BorderSide(color: AppColors.grey,width: 2),
              borderRadius: BorderRadius.circular(35)
          ),
          contentPadding: const EdgeInsets.all(10),
          hintText: hintText,
          hintStyle:  const TextStyle(
              fontSize: 16,
              color: AppColors.grey
          )
      ),
    ),
  );
}