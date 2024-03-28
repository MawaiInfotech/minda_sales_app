import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:minda_sales/bloc/profile_bloc.dart';
import 'package:minda_sales/bloc/upload_image_bloc.dart';
import 'package:minda_sales/model/profile_model.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/profile_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';
import 'package:slider_button/slider_button.dart';

import '../routes/app_routes.dart';
import '../themes/app_colors.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  final ImagePicker _picker = ImagePicker();


  XFile? pickedImage;

  late LoginService loginService;
  late ProfileService profileService;
  late ProfileBloc profileBloc;
  late UploadImageBloc uploadImageBloc;

  var userType;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loginService = Provider.of<LoginService>(context, listen: false);
    profileService = Provider.of<ProfileService>(context, listen: false);
    userType = loginService.getCurrentUser?.userType;
   profileBloc = ProfileBloc(profileService, loginService);
   profileBloc.init();
   uploadImageBloc = UploadImageBloc(profileService, loginService);
  }

  Future getImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    setState(() {
        pickedImage = image;
    });
    _changePhoto(pickedImage!.path);

  }

  Future getImageFromCamera() async {
    final XFile? image =
    await _picker.pickImage(source: ImageSource.camera);
    setState(() {
        pickedImage = image;
    });
    _changePhoto(pickedImage!.path);
  }

  Future showOptions() async {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        actions: [
          CupertinoActionSheetAction(
            child: const Text('Photo Gallery'),
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from gallery
              getImageFromGallery();
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Camera'),
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from camera
              getImageFromCamera();
              // print(pickedImage?.path ?? "");
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar:  AppBar(
        backgroundColor: AppColors.lightGrey,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(color: AppColors.black),
      //  centerTitle: true,
        elevation: 0.dw,
       // toolbarHeight: 80.dw,
        title: Text("Profile",style: TextStyle(color: AppColors.black, fontSize: 18.dw),),
        actions: [

         userType == "E" ? InkWell
            (
            onTap: (){
              Navigator.pushNamed(context, AppRoutes.newEnrollmentPage);
            },
              child: Image.asset("assets/images/add_user.png",height: 30.dw,width:30,)
          ) : const SizedBox(),
          SizedBox(width: 10.dw,)
        ],
      ),
      body: _buildBody(),
    );
  }

  _buildBody() {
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
    return SingleChildScrollView(
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildImage(model),
          _buildUploadImage(),
          _buildName(model),
          _buildEmailRow(Icons.email_outlined,model.email_id),
          userType == "E" ?_buildEmailRow(Icons.person,model.reportmane_empid) : const SizedBox(),
          userType == "E" ? _buildEmailRow(Icons.phone_android,model.mob_no) : const SizedBox(),
          userType == "E" ? _buildEmailRow(Icons.contact_page_outlined,model.designation) : const SizedBox(),
          SizedBox(height: 40.dh,),
          userType == "E" ? _buildReportContainer("assets/images/report1.png", "My Reports",1) : const SizedBox(),
          userType == "E" ? _buildReportContainer("assets/images/report.png", "Emp Details Report",2) : const SizedBox(),
          userType == "E" ?_buildMarketButton() : const SizedBox()


          // _buildButton()
        ],
      ),
    );
  }

  _buildImage(ProfileModel model){
    return  Center(
      child: Container(
        margin: EdgeInsets.only(top: 50.dw),
        height: 120.dw,
        width: 120.dw,
        padding: EdgeInsets.all(2.dw),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  AppColors.orangeShade100,
                  AppColors.lightBlue,
                ])
        ),
        child: model.img.isNotEmpty ? Container(
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
              image: DecorationImage(image:
               NetworkImage(model.img) )
          ),
        ) :
        Container(
          decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
              image: DecorationImage(image:
              AssetImage("assets/images/silcaman.png") )
          ),
        ),
      ),
    );
  }



  _buildUploadImage(){
    return TextButton(onPressed: showOptions, child: const Text("Upload Image"));
  }

  _buildName(ProfileModel model){
    return  Padding(
      padding: EdgeInsets.only(top: 10.dw),
      child: Text(model.user_name,style: TextStyle(
          fontSize: 20.dw,
          fontWeight: FontWeight.bold
      ),),
    );
  }

  _buildEmailRow(IconData icon,String text){
    return  Padding(
      padding:  EdgeInsets.only(top: 8.0.dw),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
           Icon(icon,size: 20.dw,),
          Text(text,style: TextStyle(color: AppColors.grey.shade800),),
        ],
      ),
    );
  }

  _buildReportContainer(String image, String text,int index){
    return  InkWell(
      onTap: (){
        if(index == 1){
          Navigator.pushNamed(context, AppRoutes.reportHistoryPage);
        }
        if(index == 2){
          Navigator.pushNamed(context, AppRoutes.locationDetailPage);
        }
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(vertical: 5.dw,horizontal: 20.dw),
        padding: EdgeInsets.symmetric(vertical: 10.dw,horizontal: 20.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50.dw),
            color: AppColors.grey.shade100
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Image.asset(image,scale: 15.dw,),
                SizedBox(width: 15.dw,),
                Text(text,style: TextStyle(
                    fontSize: 19.dw,
                    fontWeight: FontWeight.w500
                ),)
              ],
            ),
            Image.asset("assets/images/right_arrow.png",scale: 14.dw,),
          ],
        ),
      ),
    );
  }

  _buildMarketButton(){
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.dw)
        )
      ),
        onPressed: (){
          Navigator.pushNamed(context, AppRoutes.addMarketPage);
        },
        child: Padding(
          padding:  EdgeInsets.all(15.0.dw),
          child: const Text("Add Market/Route"),
        )
    );
  }

  _changePhoto(file) async {
    await uploadImageBloc.init(file);
    final state= uploadImageBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
          profileBloc.init();
        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }

}
