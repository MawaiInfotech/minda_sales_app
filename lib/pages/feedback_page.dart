
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {

  List userType = ["Dealer","Employee","Other"];

  String user ="Dealer";

 final ImagePicker _picker = ImagePicker();

  XFile? pickedImage;
  XFile? pickedImage1;
  XFile? pickedImage2;
  XFile? pickedImage3;

 // bool isPicked = false;


  //Image Picker function to get image from gallery
  Future getImageFromGallery(int number) async {
    final XFile? image =
    await _picker.pickImage(source: ImageSource.gallery);

      setState(() {
        if(number == 1){
          pickedImage = image;
        }
        if(number == 2){
          pickedImage1 = image;
        }
        if(number == 3){
          pickedImage2 = image;
        }
        if(number == 4){
          pickedImage3 = image;
        }
      });
  }

  //Image Picker function to get image from camera
  Future getImageFromCamera(int number) async {
    final XFile? image =
    await _picker.pickImage(source: ImageSource.camera);
      setState(() {
        if(number == 1){
          pickedImage = image;
        }
        if(number == 2){
          pickedImage1 = image;
        }
        if(number == 3){
          pickedImage2 = image;
        }
        if(number == 4){
          pickedImage3 = image;
        }
      });
  }

  //Show options to get image from camera or gallery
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
              getImageFromGallery(1);
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Camera'),
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from camera
              getImageFromCamera(1);
              print(pickedImage?.path ?? "");
            },
          ),
        ],
      ),
    );
  }
  Future showOptions1() async {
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
              getImageFromGallery(2);
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Camera'),
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from camera
              getImageFromCamera(2);
            },
          ),
        ],
      ),
    );
  }
  Future showOptions2() async {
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
              getImageFromGallery(3);
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Camera'),
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from camera
              getImageFromCamera(3);
            },
          ),
        ],
      ),
    );
  }
  Future showOptions3() async {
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
              getImageFromGallery(4);
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Camera'),
            onPressed: () {
              // close the options modal
              Navigator.of(context).pop();
              // get image from camera
              getImageFromCamera(4);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      body: _buildBody(),
    );
  }

  _buildBody(){
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeadingText("Feedback"),
          _buildUserTypeDropdown(),
          _buildSearchName(),
          _buildDetailsTextField(),
          _buildUploadImageContainer(),
          _buildCameraText(),
          _buildSubmit()
        ],
      ),
    );
  }

  _buildHeadingText(String title){
    return Container(
      width: ScreenSizeConfig.getFullWidth,

      decoration:BoxDecoration(gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [
            AppColors.blue,
            AppColors.orangeShade300
          ])),
      child: Padding(
        padding: EdgeInsets.all(8.0.dw),
        child: Text(title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
        ),
      ),
    );
  }

  _buildUserTypeDropdown(){
    return Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.5.dw),
        decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
            gradient: LinearGradient(
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
        colors: [
        AppColors.blue,
        AppColors.orangeShade300
        ])),
    child: Container(
       width:double.infinity,
      height: 50.dh,
      padding: EdgeInsets.symmetric(horizontal:10.dw),
     // alignment: Alignment.center,
      decoration: BoxDecoration(

        borderRadius: BorderRadius.circular(10.dw),
        color:AppColors.white
      ),
      child: DropdownButton<String>(
        underline: Container(),
        isExpanded: true,
        items: userType.map((e){
          return DropdownMenuItem<String>(
              value: e,
              child: Text(e,style: TextStyle(fontSize: 14.dw),)
          );

        }).toList(),
        value: user,
        onChanged: (val){
          setState(() {
            user = val!;
            print(user);
          });
        },
      ),
    ),
    );
  }

  _buildSearchName(){
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
      padding: EdgeInsets.all(1.5.dw),
      decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                AppColors.blue,
                AppColors.orangeShade300
              ])),
      child: Container(
        height: 50.dw,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10.dw)
        ),
        child: TextField(
          style: TextStyle(
            fontSize: 14.dw
          ),
          decoration: InputDecoration(
            hintText: "Search by name",
              hintStyle: TextStyle(
              fontSize: 14.dw
          ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal:10.dw)
          ),
        ),
      ),
    );
  }

  _buildDetailsTextField(){
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
      padding: EdgeInsets.all(1.5.dw),
      decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                AppColors.blue,
                AppColors.orangeShade300
              ])),
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10.dw)
        ),
        child: TextField(
          maxLines: 3,
          decoration: InputDecoration(
              hintText: "Type here.......",
              hintStyle: TextStyle(
                fontSize: 14.dw
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(10.dw)
          ),
        ),
      ),
    );
  }

  _border(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.grey, width: 1.dw),
        borderRadius: BorderRadius.circular(10.dw));
  }

  _buildUploadImageContainer(){
    return Padding(
      padding:  EdgeInsets.all(10.dw),
      child: Column(
        children: [
          Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
           if(pickedImage == null)
             InkWell(

               onTap: showOptions,
                 child: Image.asset("assets/images/camera.png",height: 100.dw,width: 100.dw,))
               else SizedBox(height: 100.dw,width: 100.dw,child:  Image.file(File(pickedImage!.path)),),

            if(pickedImage1 == null)
              InkWell(
                  onTap: showOptions1,
                  child: Image.asset("assets/images/camera.png",height: 100.dw,width: 100.dw,))
            else SizedBox(height: 100.dw,width: 100.dw,child:  Image.file(File(pickedImage1!.path)),),
          ],
        ),
          SizedBox(height: 50.dh,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              if(pickedImage2 == null)
                InkWell(
                    onTap: showOptions2,
                    child: Image.asset("assets/images/camera.png",height: 100.dw,width: 100.dw,))
              else SizedBox(height: 100.dw,width: 100.dw,child:  Image.file(File(pickedImage2!.path)),),

              if(pickedImage3 == null)
                InkWell(
                    onTap: showOptions3,
                    child: Image.asset("assets/images/camera.png",height: 100.dw,width: 100.dw,))
              else Container(
                height: 120.dw,
                width: 120.dw,
                decoration: BoxDecoration(
              //  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: FileImage(File(pickedImage3!.path))
                  )
                ),
              //  child:  Image.file(File(pickedImage3!.path)),
              ),
            ],
          )
      ],),
    );
  }

  _buildCameraText(){
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 10.0.dh),
      child: Text("*kindly upload the picture of related feedback",style: TextStyle(
        color: AppColors.blue,
        fontSize: 11.dw
      ),),
    );
  }

  _buildSubmit(){
    return Padding(
      padding:  EdgeInsets.all(10.dw),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
        ),
          onPressed: (){}
          ,
          child: const Center(child: Text("Submit"))),
    );
  }
}
