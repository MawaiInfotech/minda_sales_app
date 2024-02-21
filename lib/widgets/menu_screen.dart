import 'package:flutter/material.dart';
import 'package:minda_sales/bloc/logout_bloc.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:provider/provider.dart';

import '../pages/login_page.dart';
import '../routes/app_routes.dart';
import '../services/login_service.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {

  var name;
  var email;

  late LogoutBloc logoutBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final loginService = Provider.of<LoginService>(context, listen: false);
    name = loginService.getCurrentUser?.userName;
    email = loginService.getCurrentUser?.emailId;
    logoutBloc = LogoutBloc(loginService);
  }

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
          _buildProfileTile("Profile", "assets/images/user-profile.png"),

          _buildDisclaimerListTile("Disclaimer", "assets/images/disclaimer.png"),
          _buildPrivacyListTile("Privacy Policy", "assets/images/privacy_policy.png"),
          _buildContactListTile("Contact Us", "assets/images/contact.png"),
          _buildLogoutTile("Logout", "assets/images/logout.png"),
        ],
      ),
    );
  }

  _buildHeaderImage(){
    return  SizedBox(
      height: 180.dh,
      child: Image.network(
       "",
        width: 40.dw,
        height: 40.dw,
        errorBuilder: (BuildContext context, Object exception,
            StackTrace? stackTrace) {
          return  Image.asset("assets/images/silcaman.png",width: 40.dw, height: 40.dw,scale: 2,);
        },),
    );
  }

  _buildHeaderName(){
    return Text(name,
      style: TextStyle(
          fontSize: 18.dw,
          color: AppColors.blue
      ),textAlign: TextAlign.center,);
  }

  _buildEmailText(){
    return  Padding(
      padding:  EdgeInsets.symmetric(vertical: 8.0.dw),
      child: Text(email,textAlign: TextAlign.center,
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
       _applyLogout();
      },
    );
  }

  _applyLogout() async {

    await logoutBloc.init();
    final state= logoutBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (BuildContext context) =>
                  const LoginPage()),
                  (route) => false);
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }

}