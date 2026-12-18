
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:minda_sales/bloc/complain_subtype_bloc.dart';
import 'package:minda_sales/bloc/complain_terms_bloc.dart';
import 'package:minda_sales/bloc/feedback_user_type_bloc.dart';
import 'package:minda_sales/bloc/submit_complain_bloc.dart';
import 'package:minda_sales/model/complain_subtype_model.dart';
import 'package:minda_sales/model/complain_terms_model.dart';
import 'package:minda_sales/model/feedback_user_type_model.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/services/login_service.dart';
import 'package:minda_sales/state/complain_subtype_state.dart';
import 'package:minda_sales/state/complain_terms_state.dart';
import 'package:minda_sales/state/feedback_user_type_state.dart';
import 'package:minda_sales/state/submit_complain_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../bloc/feedback_user_list.dart';
import '../model/employee_list_model.dart';
import '../prefbox.dart';
import '../state/employee_list_state.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class ComplainPage extends StatefulWidget {
  const ComplainPage({super.key});

  @override
  State<ComplainPage> createState() => _ComplainPageState();
}

class _ComplainPageState extends State<ComplainPage> {

  List typeName = ["GENERAL","TECHNICAL", "COMMERCIALS","LOGISTICS"];

  bool isTechnical = false;

  ValueNotifier<String> user = ValueNotifier("Select User Type");
  ValueNotifier<String> custCode = ValueNotifier("");
  ValueNotifier<String> subUser = ValueNotifier("Select Customer");
  ValueNotifier<String> subCustCode = ValueNotifier("");
  ValueNotifier<String> type1 = ValueNotifier("GENERAL");
  ValueNotifier<String> subType = ValueNotifier("Select specific reason");
  TextEditingController nameController = TextEditingController();
  TextEditingController feedbackController = TextEditingController();
  TextEditingController machineNameController = TextEditingController();
  TextEditingController machineSerialNoController = TextEditingController();
  TextEditingController invoiceNoController = TextEditingController();

  final ImagePicker _picker = ImagePicker();

  bool isOther =false;

  XFile? pickedImage;
  XFile? pickedImage1;
  XFile? pickedImage2;
  XFile? pickedImage3;

  late FeedbackService feedbackService;
  late LoginService loginService;
  late LocationService locationService;
  late FeedbackUserTypeBloc feedbackUserTypeBloc;
  late FeedbackUserListBloc feedbackUserListBloc;
  late ComplainSubtypeBloc complainSubtypeBloc;
  late SubmitComplainBloc submitComplainBloc;

  late ComplainTermsBloc complainTermsBloc;
  bool _dialogShown = false;


  @override
  void initState() {
    super.initState();
    feedbackService = Provider.of<FeedbackService>(context, listen: false);
    loginService = Provider.of<LoginService>(context, listen: false);
    locationService = Provider.of<LocationService>(context, listen: false);
    feedbackUserTypeBloc = FeedbackUserTypeBloc(feedbackService);
    feedbackUserTypeBloc.init();
    complainSubtypeBloc = ComplainSubtypeBloc(feedbackService);
    complainSubtypeBloc.init("G");
    feedbackUserListBloc = FeedbackUserListBloc(feedbackService,);
    submitComplainBloc = SubmitComplainBloc(feedbackService,);
    complainTermsBloc = ComplainTermsBloc(feedbackService);
    complainTermsBloc.init();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_dialogShown) {
        _dialogShown = true;  // prevent reopening
        _showDialog();
      }
    });
  }

  void clear(){
    user.value = "Select User Type";
    custCode.value = "";
    subUser.value = "Select Customer";
    subCustCode.value ="";
    nameController.clear();
    feedbackController.clear();
  }

  //Image Picker function to get image from gallery
  Future getImageFromGallery(int number) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 10);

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
    await _picker.pickImage(source: ImageSource.camera, imageQuality: 10);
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
              Navigator.of(context).pop();
              getImageFromGallery(1);
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Camera'),
            onPressed: () {
              Navigator.of(context).pop();
              getImageFromCamera(1);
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
              Navigator.of(context).pop();
              getImageFromGallery(2);
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Camera'),
            onPressed: () {
              Navigator.of(context).pop();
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
              Navigator.of(context).pop();
              getImageFromGallery(3);
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Camera'),
            onPressed: () {
              Navigator.of(context).pop();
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
              Navigator.of(context).pop();
              getImageFromGallery(4);
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Camera'),
            onPressed: () {
              Navigator.of(context).pop();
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
      appBar:  const AppTopBar("Complaint"),
      body: _buildBody(),
    );
  }

  SingleChildScrollView _buildBody(){
    return SingleChildScrollView(
      child: Column(
        children: [

          userType == "E"?_buildUserTypeDropdown(): const SizedBox(),
          userType == "E" ? (isOther ? _buildTextField("Customer name", nameController) : _buildEmployeeListBody()) : const SizedBox(),
          _buildTypeDropdown(),
          _buildComplainSubtypeDropdown(),
          isTechnical ? _buildTextField("Machine/Key Name-Model", machineNameController) : const SizedBox(),
          isTechnical ? _buildTextField("Machine/Key Serial No.", machineSerialNoController) : const SizedBox(),
          _buildTextField("Enter Invoice No", invoiceNoController),
          _buildDetailsTextField(),
          _buildUploadImageContainer(),
          _buildCameraText(),
          _buildSubmit(),
          SizedBox(height: 80.dh,)
        ],
      ),
    );
  }


  InkWell _buildUserTypeDropdown(){
    return InkWell(
      onTap: (){
        _buildUserTypeListDialog();
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            color: AppColors.blue),
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ValueListenableBuilder<String>(
            valueListenable: user,
            builder: (context, value, child) => Text(
              user.value,
              style: TextStyle(
                  color: (user.value == "Select User Type") ? AppColors.grey : AppColors.black
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> _buildUserTypeListDialog() {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Text(
              "Select User Type",
              style:
              TextStyle(fontSize: 20.dw, fontWeight: FontWeight.w500),
            ),
            content: _buildUserTypeDropdownBody(),
            actionsPadding: EdgeInsets.symmetric(vertical: 0.dw),
            actions: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "close",
                    style: TextStyle(color: AppColors.black, fontSize: 18.dw),
                  ),
                ),
              )
            ],
          );
        });
  }

  BlocConsumer<FeedbackUserTypeBloc, FeedbackUserTypeState> _buildUserTypeDropdownBody(){
    return BlocConsumer<FeedbackUserTypeBloc, FeedbackUserTypeState>(
      bloc: feedbackUserTypeBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildUserTypeLoading,
            content: _buildUserTypeContent,
            success: _buildUserTypeContent,
            failed: (form, __) => _buildUserTypeContent(form));
      },
    );
  }

  Widget _buildUserTypeLoading(List<FeedbackUserTypeModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildUserTypeContent(List<FeedbackUserTypeModel> model){
    return SizedBox(
        width: ScreenSizeConfig.getFullWidth,
        height: 160.dw,
        child:ListView.builder(
            itemCount: model.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      user.value = model[index].name;
                      custCode.value = model[index].code;
                      feedbackUserListBloc.init(custCode.value);
                      subUser.value ="Select Customer";
                      subCustCode.value = "";
                      if(custCode.value == "OT"){
                        setState(() {
                          isOther = true;
                        });
                      }
                      else{
                        setState(() {
                          isOther = false;
                        });
                      }
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(5.0.dw),
                      child: Text(model[index].name,style: TextStyle(fontSize: 15.dw),),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5.0.dw),
                    child: Divider(
                      height: 0.8.dh,
                      thickness: 1.dw,
                      color: AppColors.grey,
                    ),
                  )
                ],
              );
            })
    );
  }

  // build sub user list

  _buildEmployeeListBody(){
    return BlocConsumer<FeedbackUserListBloc, EmployeeListState>(
      bloc: feedbackUserListBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildEmployeeLoading,
            content: _buildEmployeeContent,
            success: _buildEmployeeContent,
            failed: (form, __) => _buildEmployeeContent(form));
      },
    );
  }

  Widget _buildEmployeeLoading(List<EmployeeListModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildEmployeeContent(List<EmployeeListModel> model){
    return InkWell(
      onTap: (){
        _buildUserListDialog(model);
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            color: AppColors.blue),
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ValueListenableBuilder<String>(
            valueListenable: subUser,
            builder: (context, value, child) => Text(
              subUser.value,
              style: TextStyle(
                  color: (subUser.value ==
                      "Select Customer")
                      ? AppColors.grey
                      : AppColors.black),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _buildUserListDialog(List<EmployeeListModel> model) {
    final listNotifier = SearchableEmployeeListNotifier(model);
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Select or search User",
                  style:
                  TextStyle(fontSize: 16.dw, fontWeight: FontWeight.w500),
                ),
                TextFormField(
                  onChanged: listNotifier.filterBasedOn,
                  decoration:  InputDecoration(
                      hintText: "search here...",
                      hintStyle: TextStyle(fontSize: 14.dw),
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColors.black,
                        size: 22.dw,
                      )),
                )
              ],
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                height: 200.dw,
                child:ValueListenableBuilder<List<EmployeeListModel>>(
                    valueListenable: listNotifier,
                    builder: (context, list, widget){
                      return ListView.builder(
                          itemCount: list.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    subUser.value = custCode.value == "LS" ? list[index].name : list[index].firmName;
                                    subCustCode.value = list[index].custCode;
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(
                                      "${custCode.value == 'LS' ? list[index].name : list[index].firmName} - ${list[index].mobileNo}",style: TextStyle(fontSize: 15.dw),),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(5.0.dw),
                                  child: Divider(
                                    height: 0.8.dh,
                                    thickness: 1.dw,
                                    color: AppColors.grey,
                                  ),
                                )
                              ],
                            );
                          });
                    }
                )
            ),
            actionsPadding: EdgeInsets.symmetric(vertical: 0.dw),
            actions: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "close",
                    style: TextStyle(color: AppColors.black, fontSize: 18.dw),
                  ),
                ),
              )
            ],
          );
        });
  }

  _buildTypeDropdown(){
    return InkWell(
      onTap: (){
        _buildTypeListDialog();
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            color: AppColors.blue),
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ValueListenableBuilder<String>(
            valueListenable: type1,
            builder: (context, value, child) => Text(
              type1.value,
              style: const TextStyle(
                  color: AppColors.black),
            ),
          ),
        ),
      ),
    );
  }

  _buildTypeListDialog() {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Text(
              "Select User Type",
              style:
              TextStyle(fontSize: 20.dw, fontWeight: FontWeight.w500),
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                height: 160.dw,
                child:ListView.builder(
                    itemCount: typeName.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              type1.value = typeName[index];

                              if(type1.value == "TECHNICAL"){
                                setState(() {
                                  complainSubtypeBloc.init("T");
                                  isTechnical = true;
                                });
                              }
                              else if(type1.value == "GENERAL"){
                                setState(() {
                                  complainSubtypeBloc.init("G");
                                  isTechnical = false;
                                });
                              }
                              else if(type1.value == "COMMERCIALS"){
                                setState(() {
                                  complainSubtypeBloc.init("C");
                                  isTechnical = false;
                                });

                              }
                              else if(type1.value == "LOGISTICS"){
                                setState(() {
                                  complainSubtypeBloc.init("L");
                                  isTechnical = false;
                                });

                              }
                              else{
                                setState(() {
                                  isTechnical = false;
                                });
                              }
                              Navigator.pop(context);
                            },
                            child: Padding(
                              padding: EdgeInsets.all(5.0.dw),
                              child: Text(typeName[index],style: TextStyle(fontSize: 15.dw),),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(5.0.dw),
                            child: Divider(
                              height: 0.8.dh,
                              thickness: 1.dw,
                              color: AppColors.grey,
                            ),
                          )
                        ],
                      );
                    })
            ),
          );
        });
  }

  /// build complaint sub type

  _buildComplainSubtypeDropdown(){
    return InkWell(
      onTap: (){
        _buildComplainSubtypeTypeListDialog();
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw),
            color: AppColors.blue),
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ValueListenableBuilder<String>(
            valueListenable: subType,
            builder: (context, value, child) => Text(
              subType.value,
              style: TextStyle(
                  color: (subType.value == "Select specific reason") ? AppColors.grey : AppColors.black
              ),
            ),
          ),
        ),
      ),
    );
  }

  _buildComplainSubtypeTypeListDialog() {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Text(
              "Select Specific Reason",
              style:
              TextStyle(fontSize: 20.dw, fontWeight: FontWeight.w500),
            ),
            content: _buildComplainSubTypeDropdownBody(),
            actionsPadding: EdgeInsets.symmetric(vertical: 0.dw),
            actions: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "close",
                    style: TextStyle(color: AppColors.black, fontSize: 18.dw),
                  ),
                ),
              )
            ],
          );
        });
  }

  _buildComplainSubTypeDropdownBody(){
    return BlocConsumer<ComplainSubtypeBloc, ComplainSubtypeState>(
      bloc: complainSubtypeBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildComplainSubtypeLoading,
            content: _buildComplainSubtypeContent,
            success: _buildComplainSubtypeContent,
            failed: (form, __) => _buildComplainSubtypeContent(form));
      },
    );
  }

  Widget _buildComplainSubtypeLoading(List<ComplainSubtypeModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildComplainSubtypeContent(List<ComplainSubtypeModel> model){
    return SizedBox(
        width: ScreenSizeConfig.getFullWidth,
        // height: 160.dw,
        child:ListView.builder(
            itemCount: model.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      subType.value = model[index].meaning;
                      //  custCode.value = model[index].code;
                      //   feedbackUserListBloc.init(custCode.value);
                      //   subUser.value ="Select Customer";
                      //   subCustCode.value = "";
                      //   if(custCode.value == "OT"){
                      //     setState(() {
                      //       isOther = true;
                      //     });
                      //   }
                      //   else{
                      //     setState(() {
                      //       isOther = false;
                      //     });
                      //   }
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: EdgeInsets.all(5.0.dw),
                      child: Text(model[index].meaning,style: TextStyle(fontSize: 15.dw),),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5.0.dw),
                    child: Divider(
                      height: 0.8.dh,
                      thickness: 1.dw,
                      color: AppColors.grey,
                    ),
                  )
                ],
              );
            })
    );
  }

  _buildTextField(String hintText, TextEditingController controller){
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
      padding: EdgeInsets.all(1.dw),
      decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          color: AppColors.blue),
      child: Container(
        height: 50.dw,
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10.dw)
        ),
        child: TextField(
          controller: controller,
          style: TextStyle(
              fontSize: 17.dw
          ),
          decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(
                  fontSize: 17.dw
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
      padding: EdgeInsets.all(1.dw),
      decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          color: AppColors.blue
      ),
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10.dw)
        ),
        child: TextField(
          controller: feedbackController,
          maxLines: 3,
          decoration: InputDecoration(
              hintText: "Type here.......",
              hintStyle: TextStyle(
                  fontSize: 17.dw
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(10.dw)
          ),
        ),
      ),
    );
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
                    child: Container(
                      height: 80.dw,
                      width: 80.dw,
                      decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(5.dw)
                      ),
                      child:
                      Center(
                        child:
                        Icon(Icons.camera_alt_outlined,color: AppColors.white,size: 40.dw,),
                      )
                      ,))
              else SizedBox(
                height: 80.dw,
                width: 80.dw,
                child: pickedImage == null
                    ?  Center(child: Icon(Icons.camera_alt_outlined, color: AppColors.white, size: 40.dw))
                    : Image.file(File(pickedImage!.path)),
              ),


              if(pickedImage1 == null)
                InkWell(
                    onTap: showOptions1,
                    child: Container(
                      height: 80.dw,
                      width: 80.dw,
                      decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(5.dw)
                      ),
                      child:
                      Center(
                        child:
                        Icon(Icons.camera_alt_outlined,color: AppColors.white,size: 40.dw,),
                      )
                      ,))
              else SizedBox(
                height: 80.dw,
                width: 80.dw,
                child: pickedImage == null
                    ?  Center(child: Icon(Icons.camera_alt_outlined, color: AppColors.white, size: 40.dw))
                    : Image.file(File(pickedImage1!.path)),
              )
              ,
            ],
          ),
          SizedBox(height: 50.dh,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              if(pickedImage2 == null)
                InkWell(
                    onTap: showOptions2,
                    child: Container(
                      height: 80.dw,
                      width: 80.dw,
                      decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(5.dw)
                      ),
                      child:
                      Center(
                        child:
                        Icon(Icons.camera_alt_outlined,color: AppColors.white,size: 40.dw,),
                      )
                      ,))
              else SizedBox(
                height: 80.dw,
                width: 80.dw,
                child: pickedImage == null
                    ?  Center(child: Icon(Icons.camera_alt_outlined, color: AppColors.white, size: 40.dw))
                    : Image.file(File(pickedImage2!.path)),
              ),

              if(pickedImage3 == null)
                InkWell(
                    onTap: showOptions3,
                    child: Container(
                      height: 80.dw,
                      width: 80.dw,
                      decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(5.dw)
                      ),
                      child:
                      Center(
                        child:
                        Icon(Icons.camera_alt_outlined,color: AppColors.white,size: 40.dw,),
                      )
                      ,))
              else SizedBox(
                height: 80.dw,
                width: 80.dw,
                child: pickedImage == null
                    ?  Center(child: Icon(Icons.camera_alt_outlined, color: AppColors.white, size: 40.dw))
                    : Image.file(File(pickedImage3!.path)),
              )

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
    return BlocConsumer<SubmitComplainBloc, SubmitComplainState>(
        bloc: submitComplainBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message ?? "Something")));
                clear();
                Navigator.pop(context);
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(message, style: TextStyle(color: AppColors.white),)));
              },
              orElse: () {});
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return  const Center(child: CircularProgressIndicator());
          }, orElse: () {
            return   Padding(
              padding:  EdgeInsets.all(10.dw),
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red
                  ),
                  onPressed: () async{
                    if(pickedImage == null || pickedImage1 == null || pickedImage2 == null || pickedImage3 == null ){
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please select images")));
                    }
                    else {
                      await submitComplainBloc.init(
                          userType == "E" ? custCode.value : "",
                          userType == "E" ? (custCode.value == "OT" ? nameController.text : subCustCode.value) : userCode,
                          feedbackController.text,
                          type1.value,
                          type1.value == "TECHNICAL" ? machineSerialNoController.text : "",
                          type1.value == "TECHNICAL" ? machineNameController.text : "",
                          pickedImage?.path,
                          pickedImage1?.path,
                          pickedImage2?.path,
                          pickedImage3?.path,
                          invoiceNoController.text,
                          subType.value
                      );
                    }
                  },
                  child: const Center(child: Text("Submit"))),
            );
          });
        });
  }


  _showDialog() async{
    await Future.delayed(const Duration(milliseconds: 50));
    return showDialog(
      context: context,
      builder: (ctx) => _buildDialogBody(),
    );
  }

  _buildDialogBody(){
    return BlocConsumer<ComplainTermsBloc, ComplainTermsState>(
      bloc: complainTermsBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildDialogLoading,
            content: _buildDialogContent,
            success: _buildDialogContent,
            failed: (form, __) => _buildDialogContent(form));
      },
    );
  }

  Widget _buildDialogLoading(ComplainTermsModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildDialogContent(ComplainTermsModel model) {
    return AlertDialog(
      insetPadding: EdgeInsets.all(20.dw),
      title: const Text("Terms & Conditions"),
      content:Text(model.data,style:  TextStyle(color: AppColors.black,fontSize: 15.dw),),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: const Text("ok"))
      ],
    );
  }


}

class SearchableEmployeeListNotifier extends ValueNotifier<List<EmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
    print("INITIAL VALUE WAS $value");
  }

  late List<EmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.name.toLowerCase().startsWith(query)
          || e.mobileNo.toLowerCase().startsWith(query)
          || e.firmName.toLowerCase().startsWith(query),
      ).toList();
    }
    notifyListeners();
  }
}
