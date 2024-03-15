import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:minda_sales/bloc/signup_address_bloc.dart';
import 'package:minda_sales/model/signup_address_model.dart';
import 'package:minda_sales/state/signup_address_state.dart';
import 'package:provider/provider.dart';
import '../bloc/customer_category_bloc.dart';
import '../bloc/signup_bloc.dart';
import '../bloc/state_code_bloc.dart';
import '../model/customer_category_model.dart';
import '../model/state_code_model.dart';
import '../services/login_service.dart';
import '../services/profile_service.dart';
import '../state/customer_category_state.dart';
import '../state/signup_state.dart';
import '../state/state_code_state.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';
import '../widgets/app_top_bar.dart';

class NewEnrollmentPage extends StatefulWidget {
  const NewEnrollmentPage({super.key});

  @override
  State<NewEnrollmentPage> createState() => _NewEnrollmentPageState();
}

class _NewEnrollmentPageState extends State<NewEnrollmentPage> {

  TextEditingController nameController = TextEditingController();
  TextEditingController shopController = TextEditingController();
  TextEditingController remarkController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  ValueNotifier<String> stateName = ValueNotifier("SELECT STATE");
  ValueNotifier<String> stateCode = ValueNotifier("");
  ValueNotifier<String> businessType = ValueNotifier("DEALER");

  late LoginService loginService;

  late ProfileService profileService;

  late CustomerCategoryBloc customerCategoryBloc;

  late StateCodeBloc stateCodeBloc;

  late SignupBloc signupBloc;

  late SignupAddressBloc signupAddressBloc;

  final ImagePicker _picker = ImagePicker();

  XFile? pickedImage;
  XFile? pickedImage1;

  var token;
  var userId;

  var cAddress;

  @override
  void initState() {
    loginService = Provider.of<LoginService>(context, listen: false);
    token = loginService.getCurrentUser?.token;
    userId = loginService.getCurrentUser?.userId;
    profileService = Provider.of<ProfileService>(context, listen: false);
    customerCategoryBloc = CustomerCategoryBloc(profileService);
    customerCategoryBloc.init();
    stateCodeBloc = StateCodeBloc(loginService);
    stateCodeBloc.init();
    signupBloc = SignupBloc(loginService);
    signupAddressBloc = SignupAddressBloc(loginService);
    signupAddressBloc.init(token);
    super.initState();
  }

  void clear(){
    nameController.clear();
    phoneController.clear();
    emailController.clear();
    addressController.clear();
    cityController.clear();
    pinCodeController.clear();
    remarkController.clear();
    stateName.value = "Select State";
    stateCode.value = "";
    businessType.value = "Dealer";

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeadingText("New Enrollment"),
            buildSignupSection(),
          ],
        ),
      )


    );
  }


  buildSignupSection() {
    return Padding(
      padding:  EdgeInsets.all(15.dw),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBusinessTypeBody(),
          SizedBox(height: 8.dh,),
          _buildTextField(Icons.shop_2, "Enter Shop/Firm Name", false, shopController),
          _buildTextField(Icons.person_outline_outlined, "Enter Name", false, nameController),
          _buildTextField(Icons.phone_outlined, "Enter Mobile Number", false, phoneController),
          _buildTextField(Icons.email_outlined, "Enter email", false, emailController),
          _buildTextField(Icons.location_history_outlined, "Enter Address", false, addressController),
          _buildTextField(Icons.location_city, "Enter City", false, cityController),
          _buildStateListBody(),
          SizedBox(height: 8.dh,),
          _buildTextField(Icons.pin_drop_outlined, "Enter Pin Code", false, pinCodeController),
          _buildRemarkTextField(),
          SizedBox(height: 7.dh,),
          _buildCurrentAddressBody(),
          SizedBox(height: 7.dh,),
          _buildImageRow(),
          buildSubmitContainer()
        ],
      ),
    );
  }

  _buildHeadingText(String title){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw,),
      child: Container(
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
      ),
    );
  }

  _buildTextField(IconData icon, String hintText, bool isPassword,TextEditingController controller) {
    return Padding(
      padding:  EdgeInsets.only(bottom: 8.0.dh),
      // height: 60.dh,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.dw)
        ),
        child: TextField(
          style: TextStyle(
              fontSize: 15.dw
          ),
          controller: controller,
          obscureText: isPassword,
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
              enabledBorder: _border(),
              focusedBorder: _focusedBorder(),
              contentPadding:  EdgeInsets.symmetric(horizontal:10.dw),
              hintText: hintText,
              hintStyle:  TextStyle(fontSize: 16.dw, color: AppColors.grey)),
        ),
      ),
    );
  }

  _buildRemarkTextField() {
    return Padding(
      padding:  EdgeInsets.only(bottom: 8.0.dh),
      // height: 60.dh,
      child: Card(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.dw)
        ),
        child: TextField(
          style: TextStyle(
              fontSize: 17.dw
          ),
          maxLines: 3,
          controller: remarkController,
          decoration: InputDecoration(
              enabledBorder: _border(),
              focusedBorder: _focusedBorder(),
              contentPadding:  EdgeInsets.all(10.dw),
              hintText: "Type here......",
              hintStyle:  TextStyle(fontSize: 16.dw, color: AppColors.grey)),
        ),
      ),
    );
  }

  _border(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.blue.shade100, width: 1.dw),
        borderRadius: BorderRadius.circular(10.dw));
  }

  _focusedBorder(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.blue, width: 1.dw),
        borderRadius: BorderRadius.circular(10.dw));
  }

  _buildStateListBody(){
    return BlocConsumer<StateCodeBloc, StateCodeState>(
      bloc: stateCodeBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildStateCodeLoading,
            content: _buildStateCodeContent,
            success: _buildStateCodeContent,
            failed: (form, __) => _buildStateCodeContent(form));
      },
    );
  }

  Widget _buildStateCodeLoading(List<StateCodeModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildStateCodeContent(List<StateCodeModel> model){
    return InkWell(
      onTap: (){
        _buildStateListDialog(model);
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.dw)
        ),
        child: Container(
          alignment: Alignment.centerLeft,
           height: 60.dh,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(width: 1.dw,color: AppColors.blue.shade100)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ValueListenableBuilder<String>(
                valueListenable: stateName,
                builder: (context, value, child) => Text(
                  stateName.value,
                  style: TextStyle(
                      color:  AppColors.black,fontSize: 15.dw),
                ),
              ),
              Icon(Icons.arrow_drop_down)
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _buildStateListDialog(List<StateCodeModel> model) {
    final listNotifier = SearchableStateListNotifier(model);
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            // actionsPadding: EdgeInsets.all(5.dw),
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            // contentPadding: EdgeInsets.all(10.dw),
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
                      contentPadding: EdgeInsets.all(1.dw),
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColors.black,
                        size: 22.dw,
                      ),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey.shade300,),
                        borderRadius: BorderRadius.circular(30.dw)
                    ),
                    focusedBorder:  OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey.shade300),
                        borderRadius: BorderRadius.circular(30.dw)
                    ),
                  ),
                )
              ],
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                height: 200.dw,
                child:ValueListenableBuilder<List<StateCodeModel>>(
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
                                    stateName.value = list[index].name;
                                    stateCode.value = list[index].code;

                                    Navigator.pop(context);
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(list[index].name,style: TextStyle(fontSize: 15.dw),),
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

  _buildBusinessTypeBody(){
    return BlocConsumer<CustomerCategoryBloc, CustomerCategoryState>(
      bloc: customerCategoryBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildBusinessTypeLoading,
            content: _buildBusinessTypeContent,
            success: _buildBusinessTypeContent,
            failed: (form, __) => _buildBusinessTypeContent(form));
      },
    );
  }

  Widget _buildBusinessTypeLoading(List<CustomerCategoryModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildBusinessTypeContent(List<CustomerCategoryModel> model){
    return InkWell(
      onTap: (){
        _buildBusinessListDialog(model);
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.dw)
        ),
        child: Container(
          height: 60.dh,
          alignment: Alignment.centerLeft,
          // height: 60.dh,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(width: 1.dw,color: AppColors.blue.shade100)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ValueListenableBuilder<String>(
                valueListenable: businessType,
                builder: (context, value, child) => Text(
                  businessType.value,
                  style: TextStyle(
                      color: AppColors.black,fontSize: 16.dw),
                ),
              ),
              const Icon(Icons.arrow_drop_down)
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _buildBusinessListDialog(List<CustomerCategoryModel> model) {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            // actionsPadding: EdgeInsets.all(5.dw),
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            // contentPadding: EdgeInsets.all(10.dw),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                height: 180.dw,
                child:ListView.builder(
                    itemCount: model.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              businessType.value = model[index].cust_grp_desc;

                              Navigator.pop(context);
                            },
                            child: Padding(
                              padding: EdgeInsets.all(5.0.dw),
                              child: Text(model[index].cust_grp_desc,style: TextStyle(fontSize: 15.dw),),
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

  _buildCurrentAddressBody(){
    return BlocConsumer<SignupAddressBloc, SignupAddressState>(
      bloc: signupAddressBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildCurrentAddressLoading,
            content: _buildCurrentAddressContent,
            success: _buildCurrentAddressContent,
            failed: (form, __) => _buildCurrentAddressContent(form));
      },
    );
  }

  Widget _buildCurrentAddressLoading(SignupAddressModel model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildCurrentAddressContent(SignupAddressModel model){
    cAddress = model.address;
    return Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.dw)
      ),
      child: Container(
      //  height: 60.dh,
        alignment: Alignment.centerLeft,
        // height: 60.dh,
        padding: EdgeInsets.all(10.dw),
        width: double.infinity,
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(width: 1.dw,color: AppColors.blue.shade100)
        ),
        child: Column(
         // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
           Text("Current Address : ",style: TextStyle(fontSize: 14.dw,fontWeight: FontWeight.w500,color: AppColors.blue),),
            Text(model.address,style: TextStyle(fontSize: 14.dw),)
          ],
        ),
      ),
    );
  }


  _buildImageRow(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
          child: Column(
            children: [
              ElevatedButton(onPressed: showOptions, child:  Text("Capture Shop Image",style: TextStyle(fontSize: 12.dw),)),
              Text(pickedImage?.name ?? "",style: const TextStyle(overflow: TextOverflow.ellipsis),)
            ],
          ),
        ),
        SizedBox(width: 10.dw,),
        Expanded(
          child: Column(
            children: [
              ElevatedButton(onPressed: showOptions1, child: Text("Capture Business Card Image",style: TextStyle(fontSize: 12.dw),)),
              Text(pickedImage1?.name ?? "",style: const TextStyle(overflow: TextOverflow.ellipsis),)
            ],
          ),
        ),
      ],
    );
  }

  Widget buildSubmitContainer() {
    return BlocConsumer<SignupBloc, SignupState>(
        bloc: signupBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message ?? "Something")));
                clear();
                Navigator.pop(context);
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(message)));
              },
              orElse: () {});
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return  const Center(child: CircularProgressIndicator());
          }, orElse: () {
            return Center(
              child: Container(
                  height: 60.dw,
                  width: 60.dw,
                  // margin: EdgeInsets.only(top: 20.dw),
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(60.dw)),
                  child: Container(
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              AppColors.orangeShade200,
                              AppColors.red.shade400
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight),
                        borderRadius: BorderRadius.circular(60.dw),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black.withOpacity(.3),
                            spreadRadius: 1.5.dw,
                            blurRadius: 10.dw,
                            //  offset: const Offset(1, 2)
                          ),
                        ]
                    ),
                    child: IconButton(
                      onPressed: () async {
                        if(pickedImage == null || pickedImage1 == null ){
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please select images")));
                        }
                        else {
                          await signupBloc.init(
                              token,
                              userId,
                              nameController.text,
                              phoneController.text,
                              emailController.text,
                              cityController.text,
                              stateCode.value,
                              pinCodeController.text,
                              addressController.text,
                              businessType.value,
                              shopController.text,
                              "",
                              remarkController.text,
                              cAddress,
                              pickedImage?.path ,
                              pickedImage1?.path );
                        }
                      },
                      icon:  Icon(
                        Icons.arrow_forward,
                        color: AppColors.white,
                        size: 35.dw,
                      ),
                    ),
                  )
              ),
            );
          });
        });


  }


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
              //  print(pickedImage?.path ?? "");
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




}

class SearchableStateListNotifier extends ValueNotifier<List<StateCodeModel>> {
  SearchableStateListNotifier(super.value) {
    initialValue = value;
    //  print("INITIAL VALUE WAS $value");
  }

  late List<StateCodeModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.name.toLowerCase().startsWith(query)).toList();
    }
    notifyListeners();
  }
}
