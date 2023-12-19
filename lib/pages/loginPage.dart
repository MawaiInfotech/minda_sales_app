import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

        body:Container(
          width: double.infinity,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/bg1.jpg"),
                  fit: BoxFit.cover)),
          padding:  EdgeInsets.only(top: 50.0.dh),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               SizedBox(height: 20.dh,),
              Image.asset("assets/images/minda.png",),
              Container(
                // margin: EdgeInsets.symmetric(horizontal: 30),
                padding:  EdgeInsets.only(left: 20.dw,right: 20.dw,bottom: 40.dh),
                //height: 540,
                width: MediaQuery.of(context).size.width*0.9,
                child:  Column(
                  children: [

                     SizedBox(height: 70.dh,),
                    TextFormField(
                      decoration:  InputDecoration(
                          hintText: "Email Address",
                          hintStyle: TextStyle(
                            color: AppColors.grey.shade800,
                            fontSize: 20.dw,
                          ),
                          suffixIcon:  Icon(Icons.email,color: AppColors.black,size: 25.dw,)
                      ),
                    ),
                     SizedBox(height: 20.dh,),
                    TextFormField(
                      obscureText: true,
                      decoration:  InputDecoration(
                          hintText: "Password",
                          hintStyle: TextStyle(
                            color: AppColors.grey.shade800,
                            fontSize: 20.dw,
                          ),
                          suffixIcon:  Icon(Icons.visibility,color: AppColors.black,size: 25.dw,)
                      ),
                    ),
                     SizedBox(height: 20.dh,),
                     Align(
                      alignment: Alignment.topRight,
                      child: Text("Forgot Password?",style: TextStyle(
                          color: AppColors.black,
                          fontSize: 17.dw,
                          fontWeight: FontWeight.bold
                      ),),
                    ),
                     SizedBox(height: 20.dh,),
                    Container(
                      height: 50.dh,
                      width: 300.dw,
                      decoration: BoxDecoration(
                          color: AppColors.darkOrange,
                          borderRadius: BorderRadius.circular(10.dw)
                      ),
                      child:  Center(
                        child: Text("Login",style: TextStyle(
                            color: AppColors.white,
                            fontSize: 25.dw
                        ),),
                      ),
                    ),
                    SizedBox(height: 30.dh,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an account? ",style: TextStyle(fontSize: 17.dw),),
                        Text("Sign Up  ",style: TextStyle(
                            color: AppColors.darkOrange,
                            fontWeight: FontWeight.bold,
                            fontSize: 17.dw
                        ),),
                      ],)
                  ],
                ),
              ),
               SizedBox(height: 20.dh,),


            ],
          ),
        )
    );
  }
}
