import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/logout_bloc.dart';
import 'package:minda_sales/model/profile_model.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:provider/provider.dart';
import '../bloc/profile_bloc.dart';
import '../pages/login_page.dart';
import '../routes/app_routes.dart';
import '../services/login_service.dart';
import '../services/profile_service.dart';
import '../state/profile_state.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {

  var name;
  var email;

  late LoginService loginService;
  late ProfileService profileService;
  late ProfileBloc profileBloc;

  late LogoutBloc logoutBloc;

  @override
  void initState() {
    super.initState();
    loginService = Provider.of<LoginService>(context, listen: false);
    profileService = Provider.of<ProfileService>(context, listen: false);
    name = loginService.getCurrentUser?.userName;
    email = loginService.getCurrentUser?.emailId;
    logoutBloc = LogoutBloc(loginService);
    profileBloc = ProfileBloc(profileService);
    profileBloc.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      bottomNavigationBar: const BottomAppBar(color: Colors.transparent,shadowColor: Colors.transparent,child: Text("Version : 1.9.0", textAlign: TextAlign.center,)),
      body: Column(
        children: [
          _buildHeaderBody(),
          const Divider(),
          _buildProfileTile("Profile", "assets/images/user-profile.png"),
          _buildServiceForm("Service Form", "assets/images/service-form.png"),
         // _buildIot("IOT", "assets/images/devices.png"),
          _buildLedger("Ledger", "assets/images/ledger.png") ,
          _buildHolidays("Holidays", "assets/images/holiday.png"),
          _buildFeedback("Feedback", "assets/images/feedback.png"),
          _buildDisclaimerListTile("Disclaimer", "assets/images/disclaimer.png"),
          _buildPrivacyListTile("Privacy Policy", "assets/images/privacy_policy.png"),
          _buildContactListTile("Contact Us", "assets/images/contact.png"),
          _buildDeleteAccountTile("Delete Account", "assets/images/deleteAccount.png"),
          _buildLogoutTile("Logout", "assets/images/logout.png"),
        ],
      ),
    );
  }

  BlocConsumer<ProfileBloc, ProfileState> _buildHeaderBody() {
    return BlocConsumer<ProfileBloc, ProfileState>(
      bloc: profileBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildLoading,
            content: _buildContent,
            success: _buildContent,
            failed: (form, __) => _buildContent(form));
      },
    );
  }

  Widget _buildLoading(ProfileModel model) {
    return const Center(child: CircularProgressIndicator(

    ));
  }

  Widget _buildContent(ProfileModel model){
    return Column(children: [
      _buildHeaderImage(model),
      _buildHeaderName(model),
      _buildEmailText(model),
    ],);
  }

  Center _buildHeaderImage(ProfileModel model){
    return  Center(
      child: Container(
        margin: EdgeInsets.only(top: 50.dw),
        height: 100.dw,
        width: 100.dw,
        padding: EdgeInsets.all(1.dw),
        decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.blue
        ),
        child: model.img.isNotEmpty ? Container(
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
              image: DecorationImage(
                  image: NetworkImage(model.img),
              )
          ),
        ) :
        Container(
          decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
              image: DecorationImage(
                image: AssetImage("assets/images/silcaman.png"),
              )
          ),
        ),
      ),
    );
  }

  Text _buildHeaderName(ProfileModel model){
    return Text(model.user_name,
      style: TextStyle(
          fontSize: 18.dw,
          color: AppColors.blue
      ),textAlign: TextAlign.center,);
  }

  Padding _buildEmailText(ProfileModel model){
    return  Padding(
      padding:  EdgeInsets.symmetric(vertical: 8.0.dw),
      child: Text(model.email_id,textAlign: TextAlign.center,
        style: TextStyle(
            fontSize: 14.dw
        ),),
    );
  }

  ListTile _buildContactListTile(String text, String image){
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

  ListTile _buildDisclaimerListTile(String text, String image){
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

  ListTile _buildPrivacyListTile(String text, String image){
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

  ListTile _buildProfileTile(String text, String image){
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


  ListTile _buildDeleteAccountTile(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.deleteAccount);
      },
    );
  }



  ListTile _buildFeedback(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.feedbackPage);
      },
    );
  }

  ListTile _buildHolidays(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.holidayPage);
      },
    );
  }

  ListTile _buildLedger(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.ledgerPage);
      },
    );
  }

  ListTile _buildServiceForm(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.serviceReportListScreen);
      },
    );
  }

  ListTile _buildIot(String text, String image){
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      horizontalTitleGap: 0,
      leading:Image.asset(image,scale: 25.dw,),
      title:  Text(text,style:  TextStyle(fontSize: 16.dw,fontWeight: FontWeight.w500),),
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.allDeviceScreen);
      },
    );
  }

  ListTile _buildLogoutTile(String text, String image){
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

  Future<void> _applyLogout() async {
    await logoutBloc.init();
    final state= logoutBloc.state;
    state.maybeWhen(
        success: (model, message) async{
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (BuildContext context) =>
                  const LoginPage()),
                  (route) => false
          );
         await prefsBox.delete("user_code");
         await prefsBox.delete("token");
         await prefsBox.delete("user_type");
         await prefsBox.delete("mobile");
         await prefsBox.delete("user_name");
         await prefsBox.delete("password");
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }

}