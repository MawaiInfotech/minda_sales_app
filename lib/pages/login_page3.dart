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
                top: 120.dh,
                child: Column(
                  children: [
                    Image.asset("assets/images/minda.png",alignment: Alignment.center,),
                    SizedBox(height: 80.dw,),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      height: isSignupScreen ? MediaQuery.of(context).size.height*0.40
                          : MediaQuery.of(context).size.height*0.38,
                      padding:  EdgeInsets.all(20.dw),
                      width: MediaQuery.of(context).size.width-40,
                      margin:  EdgeInsets.symmetric(horizontal: 20.dh),
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(15.dw),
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
                                            fontSize: 20.dw,
                                            fontWeight: FontWeight.bold,
                                            color: !isSignupScreen? AppColors.blue :AppColors.grey
                                        ),
                                      ),
                                      if(!isSignupScreen)
                                        Container(
                                          margin:  EdgeInsets.only(top: 5.dh),
                                          height: 3.dh,
                                          width: 55.dw,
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
                                            fontSize: 19.dw,
                                            fontWeight: FontWeight.bold,
                                            color: isSignupScreen? AppColors.blue : AppColors.grey
                                        ),
                                      ),
                                      if(isSignupScreen)
                                        Container(
                                          margin:  EdgeInsets.only(top: 5.dh),
                                          height: 3.dh,
                                          width: 70.dw,
                                          color: AppColors.orange,
                                        )
                                    ],
                                  ),
                                )
                              ],
                            ),

                            if(isSignupScreen) buildSignupSection(),
                            if(!isSignupScreen) buildSignInScreen()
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
        top: isSignupScreen ? MediaQuery.of(context).size.height*0.65
            : MediaQuery.of(context).size.height*0.63,
        left: 0,
        right: 0,
        child: Center(
          child: Container(
            height: 90.dw,
            width: 90.dw,
            padding:  EdgeInsets.all(15.dw),
            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(50.dw)
            ),
            child: !showShadow ? Container(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [AppColors.orange.shade200,AppColors.red.shade400],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight
                  ),
                  borderRadius: BorderRadius.circular(30.dw),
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
              child:  Icon(Icons.arrow_forward,color: AppColors.white,size: 35.dw,),
            ) : const Center(),
          ),
        )
    );
  }

  buildSignupSection() {
    return Container(
      margin:  EdgeInsets.only(top: 25.dh),
      child: Column(
        children: [
          buildTextField(Icons.person_outline,'User Name',false,false),
          SizedBox(height: 10.dh,),
          buildTextField(Icons.email_outlined,'email',false,false),
          SizedBox(height: 10.dh,),
          buildTextField(Icons.key_outlined,'password',false,false),

        ],
      ),
    );
  }

  Container  buildSignInScreen() {
    return Container(
      margin:  EdgeInsets.only(top: 20.dh),
      child: Column(
        children: [
          buildTextField(Icons.mail_outline, 'Info@gmail.com', false, true),
          SizedBox(height: 10.dh,),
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
                   Text('Remember me',style: TextStyle(
                      fontSize: 16.dw,color: AppColors.black
                  ),)
                ],
              ),
              TextButton(
                  onPressed: (){},
                  child:  Text("Forgot Password?",style: TextStyle(
                      fontSize: 16.dw,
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
    padding:  EdgeInsets.only(bottom: 8.0.dh),
    child: TextField(
      obscureText: isPassword,
      keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.text,
      decoration: InputDecoration(
          prefixIcon:  Icon(icon,color: AppColors.black,),
          enabledBorder: OutlineInputBorder(
              borderSide:  BorderSide(color: AppColors.grey,width:2.dw),
              borderRadius: BorderRadius.circular(35.dw)
          ),
          focusedBorder: OutlineInputBorder(
              borderSide:  BorderSide(color: AppColors.grey,width: 2.dw),
              borderRadius: BorderRadius.circular(35.dw)
          ),
          contentPadding: EdgeInsets.all(10.dw),
          hintText: hintText,
          hintStyle:  TextStyle(
              fontSize: 16.dw,
              color: AppColors.grey
          )
      ),
    ),
  );
}