import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/contact_bloc.dart';
import 'package:minda_sales/model/contact_model.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/contact_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';
import 'package:marquee/marquee.dart';
import 'package:url_launcher/url_launcher.dart';

import '../themes/app_colors.dart';

class ContactUsPage extends StatefulWidget {
  const ContactUsPage({super.key});

  @override
  State<ContactUsPage> createState() => _ContactUsPageState();
}

class _ContactUsPageState extends State<ContactUsPage> {

  late ProfileService profileService;

  late ContactBloc contactBloc;

  @override
  void initState() {
    super.initState();
    profileService = Provider.of<ProfileService>(context, listen: false);
    contactBloc = ContactBloc(profileService);
    contactBloc.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar:  const AppTopBar("Contact Us"),
      body: _buildBody(),
    );
  }
  _buildBody() {
    return BlocConsumer<ContactBloc, ContactState>(
      bloc: contactBloc,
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

  Widget _buildLoading(ContactModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(ContactModel model) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildImage(model),
          _buildDetailsRow(model),
          _buildSocialMediaRow(model),
          const Divider(),
          _buildMap(),
          _buildMarquee(model)
        ],
      ),
    );
  }

  _buildImage(ContactModel model){
    return Container(
      height: 250.dh,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
          image: NetworkImage(model.image_big,)
        )
      ),
    );
  }

  _buildDetailsRow(ContactModel model) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.0.dw, horizontal: 10.dw),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Minda Silca Engineering Pvt. Ltd.",style: TextStyle(fontSize: 18.dw,fontWeight: FontWeight.w600),),
          SizedBox(height: 20.dh,),
          Row(
            children: [
              Icon(Icons.phone_outlined,color: AppColors.red,size: 20.dw,),
              SizedBox(width: 20.dw,),
             _buildText(model.mob),
            ],
          ),
          const Divider(),
          Row(
            children: [
              Icon(Icons.phone_android_outlined,color: AppColors.red,size: 20.dw,),
              SizedBox(width: 20.dw,),
              _buildText(model.telephone),
            ],
          ),
          const Divider(),
          Row(
            children: [
              Icon(Icons.email_outlined,color: AppColors.red,size: 20.dw,),
              SizedBox(width:20.dw,),
              _buildText(model.email),
            ],
          ),
          const Divider(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.pin_drop,color: AppColors.red,size: 20.dw,),
              SizedBox(width: 20.dw,),
              _buildText(model.address),
            ],
          ),
          const Divider(),
          SizedBox(
            width: 20.dw,
          ),
        ],
      ),
    );
  }

  _buildText(String text){
    return  Flexible(
        child: Text(
          text,
          style: TextStyle(fontSize: 14.dw,fontWeight: FontWeight.w500),
        ));
  }


  _buildSocialMediaRow(ContactModel model) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 20.0.dw,vertical: 5.dh),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildSocialMediaButton(model.fb_link, "assets/images/facebook.png"),
          _buildSocialMediaButton(model.youtube_link, "assets/images/youtube.png"),
          _buildSocialMediaButton(model.twiter_link, "assets/images/twitter.png"),
          _buildSocialMediaButton(model.insta_link, "assets/images/instagram.png"),
          _buildSocialMediaButton(model.indeed_link, "assets/images/google-plus.png"),
      ],),
    );
  }

  _buildSocialMediaButton(String urlData, String img)
  {
    return InkWell(
      onTap: () async{
        final url = urlData;
        if (await canLaunchUrl(Uri.parse(url))) {
          await launch(url);
        } else {
          throw 'Could not launch : $url';
        }
      },
      child: Image.asset(img,   scale: 18.dw,),
    );
  }

  _buildMap(){
    return InkWell(
      onTap: () async {
        const url = "https://www.google.com/maps/place/Minda+Silca+Engineering+Private+Limited/@28.5381939,77.4558555,17z/data=!3m1!4b1!4m6!3m5!1s0x390ce944b7fa1bb7:0xf2a8feeac91e3ad0!8m2!3d28.5381892!4d77.4584304!16s%2Fg%2F11b81sjx2x?entry=ttu";
        if (await canLaunchUrl(Uri.parse(url))) {
        await launch(url);
        } else {
        throw 'Could not launch : $url';
        }
      },
      child: Container(
        height: 250.dh,
        margin: EdgeInsets.only(bottom: 5.dh),
        padding: EdgeInsets.all(10.dw),
        width: double.infinity,
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage("assets/images/minda_map.jpg",)
            )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(7.dw),
              decoration: BoxDecoration(
                color: AppColors.white,
                  boxShadow: [
                    BoxShadow(
                    color: AppColors.grey,
                    blurRadius: 5.0.dw,
                  ),
                  ],
              ),
              child: Text("View larger map",style: TextStyle(color: AppColors.blue,fontSize: 12.dw,fontWeight: FontWeight.w600),),
            ),
            const Spacer(),
            Center(child: Image.asset("assets/images/google.png",scale: 12.dw,))
          ],
        ),
      ),
    );
  }

  _buildMarquee(ContactModel model){
    return Container(
      margin: EdgeInsets.only(bottom: 10.dh),
      height: 30.dw,
      child: Marquee(
        text: 'Reach us on our new number : ${model.marque} ',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14.dw
        ),
        blankSpace: 100,
      ),
    );
  }

}
