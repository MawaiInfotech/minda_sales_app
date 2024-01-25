import 'package:flutter/material.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';

import '../pages/login_page.dart';
import '../routes/app_routes.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      body: ListView(
        children: [
          _buildHeaderImage(),
          _buildHeaderName(),
         _buildEmailText(),
          const Divider(),
          _buildListTile("Home", "assets/images/home.png"),
          _buildListTile("Catalogue", "assets/images/catalogue.png"),
          _buildListTile("Products", "assets/images/product.png"),
          _buildContactListTile("Contact Us", "assets/images/contact.png"),
          _buildDisclaimerListTile("Disclaimer", "assets/images/disclaimer.png"),
          _buildPrivacyListTile("Privacy Policy", "assets/images/privacy_policy.png"),
          _buildProfileTile("Profile", "assets/images/user-profile.png"),
          _buildLogoutTile("Logout", "assets/images/logout.png"),
        ],
      ),
    );
  }

  _buildHeaderImage(){
    return  SizedBox(
      height: 180.dh,
      child: Image.asset("assets/images/boy.png",scale: 6,),
    );
  }

  _buildHeaderName(){
    return Text("Minda Silca Engineering Pvt. Ltd.",
      style: TextStyle(
          fontSize: 18.dw,
          color: AppColors.blue
      ),textAlign: TextAlign.center,);
  }

  _buildEmailText(){
    return  Padding(
      padding:  EdgeInsets.symmetric(vertical: 8.0.dw),
      child: Text("silcaminda@gmail.com",textAlign: TextAlign.center,
        style: TextStyle(
            fontSize: 14.dw
        ),),
    );
  }

  _buildListTile(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        //  Navigator.pop(context);
      },
    );
  }

  _buildContactListTile(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.contactUsScreen);
      },
    );
  }

  _buildDisclaimerListTile(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.disclaimerPage);
      },
    );
  }

  _buildPrivacyListTile(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.privacyPolicyPage);
      },
    );
  }

  _buildProfileTile(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.profilePage);
      },
    );
  }

  _buildLogoutTile(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
                builder: (BuildContext context) =>
                const LoginPage()),
                (route) => false);
      },
    );
  }

}