import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../routes/app_routes.dart';
import '../themes/app_colors.dart';

class LayerThree extends StatefulWidget {
  const LayerThree({super.key});

  @override
  State<LayerThree> createState() => _LayerThreeState();
}

class _LayerThreeState extends State<LayerThree> {

  @override
  Widget build(BuildContext context) {
    bool remember = false;

    return Container(
      //  height: 584,
      padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.width * 0.15, right: 30.dw),
      width: MediaQuery.of(context).size.width,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
             Text(
              'User Code',
              style: TextStyle(
                  fontFamily: 'Poppins-Medium',
                  fontSize: 24.dw,
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(
              width: double.infinity,
              child: TextField(
                decoration: InputDecoration(
                  border: UnderlineInputBorder(),
                  hintText: 'Enter User Code',
                  hintStyle: TextStyle(color: AppColors.grey),
                ),
              ),
            ),
             SizedBox(
              height: 20.dh,
            ),
             Text(
              'Password',
              style: TextStyle(
                  fontFamily: 'Poppins-Medium',
                  fontSize: 24.dw,
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(
              width: double.infinity,
              child: TextField(
                decoration: InputDecoration(
                  border: UnderlineInputBorder(),
                  hintText: 'Enter Password',
                  hintStyle: TextStyle(color: AppColors.grey),
                ),
              ),
            ),
             SizedBox(
              height: 20.dh,
            ),
             Align(
              alignment: Alignment.topRight,
              child: Text(
                'Forgot Password ?',
                style: TextStyle(
                    color: Colors.blue,
                    fontSize: 16.dw,
                    fontFamily: 'Poppins-Medium',
                    fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(
              height: 30.dh,
            ),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Checkbox(
                      checkColor: Colors.black,
                      activeColor: Colors.blue,
                      value: remember,
                      onChanged: (bool? value) {
                         setState(() {
                           remember = value!;
                         });

                      },
                    ),
                  ),
                ),
                 Expanded(
                  flex: 3,
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      'Remember Me',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 16.dw,
                          fontFamily: 'Poppins-Medium',
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
                Container(
                  width: 100.dw,
                  height: 40.dh,
                  decoration:  BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30.dw),
                        bottomRight: Radius.circular(30.dw)),
                  ),
                  child: Center(
                    child: Text(
                      'Login',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.dw,
                          fontFamily: 'Poppins-Medium',
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
              ],
            ),
             SizedBox(
              height: 20.dh,
            ),
            Container(
              height: 0.2.dh,
              width: double.infinity,
              color: Colors.black,
            ),
             SizedBox(
              height: 30.dh,
            ),
           Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account ?  ",style: TextStyle(fontSize: 17.dw,fontWeight: FontWeight.w500),),
                  InkWell(
                      onTap: (){
                        Navigator.pushNamed(context, AppRoutes.signupPage2);
                      },
                      child: Text("Sign Up ",style: TextStyle(fontSize: 17.dw,color: AppColors.blue,fontWeight: FontWeight.w500),)),
                ],),

          ],
        ),
      ),
    );
  }
}
