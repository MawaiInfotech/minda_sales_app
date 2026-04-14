import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:minda_sales/bloc/customer_category_bloc.dart';
import 'package:minda_sales/bloc/signup_address_bloc.dart';
import 'package:minda_sales/bloc/signup_bloc.dart';
import 'package:minda_sales/model/customer_category_model.dart';
import 'package:minda_sales/model/state_code_model.dart';
import 'package:minda_sales/services/profile_service.dart';
import 'package:minda_sales/state/customer_category_state.dart';
import 'package:minda_sales/state/signup_state.dart';
import 'package:minda_sales/state/state_code_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';
import '../bloc/state_code_bloc.dart';
import '../services/login_service.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';
import 'address.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {

  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController shopController = TextEditingController();
  ValueNotifier<String> stateName = ValueNotifier("Select State");
  ValueNotifier<String> stateCode = ValueNotifier("");
  ValueNotifier<String> businessType = ValueNotifier("Select Business Type");

  late LoginService loginService;

  late ProfileService profileService;

  late CustomerCategoryBloc customerCategoryBloc;

  late StateCodeBloc stateCodeBloc;

  late SignupBloc signupBloc;

  late SignupAddressBloc signupAddressBloc;

  final ImagePicker _picker = ImagePicker();

  XFile? pickedImage;
  XFile? pickedImage1;

  var cAddress;

  var address = Address();
  String address1 = "";

  @override
  void initState() {
    super.initState();
    loginService = Provider.of<LoginService>(context, listen: false);
    profileService = Provider.of<ProfileService>(context, listen: false);
    // customerCategoryBloc = CustomerCategoryBloc(profileService);
    // customerCategoryBloc.init();
    stateCodeBloc = StateCodeBloc(loginService);
    stateCodeBloc.init();
    signupBloc = SignupBloc(loginService);
    // signupAddressBloc = SignupAddressBloc(loginService);FWil
    // signupAddressBloc.init("");
    getLocation();

  }

  void getLocation() async {
    final location = await Geolocator.getCurrentPosition();
    final results = await placemarkFromCoordinates(location.latitude, location.longitude);

    if (results.isNotEmpty) {
      final placemark = results.first;
      // print(placemark.toJson());
      address = Address.fromJson(placemark.toJson());
      setState(() {
        address1 = "${address.street} ${address.name} ${address.subLocality} ${address.locality} ${address.postalCode}";

      });
    }

  }

  void clear(){
    nameController.clear();
    phoneController.clear();
    emailController.clear();
    addressController.clear();
    cityController.clear();
    pinCodeController.clear();
    passwordController.clear();
    stateName.value = "Select State";
    stateCode.value = "";
    businessType.value = "Select Business Type";

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  const AppTopBar("Sign Up"),
      body: Container(
        width: ScreenSizeConfig.getFullWidth,
        height: MediaQuery.of(context).size.height*1,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/images/Red_Ground_2.jpg"),
                fit: BoxFit.cover
            )
        ),
        child:buildSignupSection(),
      ),
    );
  }


  buildSignupSection()  {
     //   print(address.subLocality);
      return SingleChildScrollView(
        child: Container(
          padding:  EdgeInsets.all(15.dw),
          margin: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
          decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(15.dw),
              boxShadow: [
                BoxShadow(
                    color: AppColors.black.withOpacity(0.3),
                    blurRadius: 15.dw,
                    spreadRadius: 5.dw
                ),
              ]),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopTitleText(),
              _buildTitleText("Name*"),
              _buildTextField(Icons.person, "Enter Full Name", false, nameController),
              SizedBox(height: 7.dh,),
              _buildTitleText("Shop Name*"),
              _buildTextField(Icons.shop_2, "Enter Shop/Firm Name", false, shopController),
              SizedBox(height: 7.dh,),
              _buildTitleText("Mobile*"),
              _buildTextField(Icons.phone, "Enter Mobile Number", false, phoneController),
              SizedBox(height: 7.dh,),
              _buildTitleText("Email"),
              _buildTextField(Icons.email_outlined, "Enter email", false, emailController),
              SizedBox(height: 7.dh,),
              _buildTitleText("Address*"),
              _buildTextField(Icons.location_city, "Enter Address", false, addressController),
              SizedBox(height: 7.dh,),
              _buildTitleText("City*"),
              _buildTextField(Icons.location_city, "Enter City", false, cityController),
              SizedBox(height: 7.dh,),
              _buildTitleText("State*"),
              _buildStateListContainer(),
              SizedBox(height: 7.dh,),
              _buildTitleText("Pin code*"),
              _buildTextField(Icons.pin_drop_outlined, "Enter Pin Code", false, pinCodeController),
              SizedBox(height: 7.dh,),
              _buildTitleText("Business Type*"),
              Container(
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
                    Text(
                      "Lock Smith",
                      style: TextStyle(
                          color: AppColors.black,fontSize: 15.dw),
                    ),
                   // const Icon(Icons.arrow_drop_down)
                  ],
                ),
              ),
              SizedBox(height: 7.dh,),
              _buildTitleText("Password*"),
              _buildTextField(Icons.key, "Enter password", true, passwordController),
              SizedBox(height: 7.dh,),
              _buildCurrentAddressBody(),
              SizedBox(height: 7.dh,),
              _buildImageRow(),
              buildSubmitContainer()
            ],
          ),
        ),
      );
    }

    Padding _buildTopTitleText() {
      return Padding(
        padding:  EdgeInsets.only(bottom: 10.0.dw),
        child: Align(
          alignment: Alignment.center,
          child: Text(
            'SIGNUP',
            style: TextStyle(
                fontSize: 20.dw,
                fontWeight: FontWeight.bold,
                color: AppColors.blue
            ),
          ),
        ),
      );
    }

    Text _buildTitleText(String text){
    return Text(text,style: const TextStyle(color: AppColors.blue),);
    }


  Container _buildTextField(IconData icon, String hintText, bool isPassword,TextEditingController controller) {
    return Container(
      padding:  EdgeInsets.only(bottom: 8.0.dh),
      child: TextField(
        style: TextStyle(
            fontSize: 15.dw
        ),
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          prefixIcon: Icon(icon,size: 25.dw,),
            enabledBorder: _border(),
            focusedBorder: _focusBorder(),
            contentPadding:  EdgeInsets.symmetric(horizontal:10.dw),
            hintText: hintText,
            hintStyle:  TextStyle(fontSize: 16.dw, color: AppColors.grey),
        ),
      ),
    );
  }

  _border(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.blue.shade100, width: 1.dw),
        borderRadius: BorderRadius.circular(10.dw));
  }

  _focusBorder(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.blue, width: 1.dw),
        borderRadius: BorderRadius.circular(10.dw));
  }

  _buildStateListContainer(){
    return InkWell(
      onTap: (){
        _buildStateListDialog();
      },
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
        child: ValueListenableBuilder<String>(
          valueListenable: stateName,
          builder: (context, value, child) => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                stateName.value,
                style: TextStyle(
                    color: AppColors.black,fontSize: 15.dw),
              ),
              const Icon(Icons.arrow_drop_down)
            ],
          ),
        ),
      ),
    );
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
    final listNotifier = SearchableStateListNotifier(model);
    return AlertDialog(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10))),
      titlePadding: EdgeInsets.symmetric(horizontal: 20.dw,vertical: 5.dh),
      contentPadding: EdgeInsets.symmetric(horizontal: 20.dw,vertical: 5.dh),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              "Select or search State",
              style:
              TextStyle(fontSize: 18.dw, fontWeight: FontWeight.w500,color: AppColors.blue),
            ),
          ),
          SizedBox(height: 10.dh,),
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
        //  height: 200.dw,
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
  }

  Future<void> _buildStateListDialog() {

    return showDialog(
        context: context,
        builder: (context) {
          return _buildStateListBody();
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
        child: ValueListenableBuilder<String>(
          valueListenable: businessType,
          builder: (context, value, child) => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                businessType.value,
                style: TextStyle(
                    color: AppColors.black,fontSize: 15.dw),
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
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
              //  height: 180.dw,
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



  Widget  _buildCurrentAddressBody(){
    return Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.dw)
      ),
      child: Container(
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.all(10.dw),
        width: double.infinity,
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(width: 1.dw,color: AppColors.blue.shade100)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Current Address : ",style: TextStyle(fontSize: 14.dw,fontWeight: FontWeight.w500,color: AppColors.blue),),
            Text(address1,style: TextStyle(fontSize: 14.dw),)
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
              ElevatedButton(onPressed: showOptions, child:  Text("Shop Card Image",style: TextStyle(fontSize: 13.dw),)),
              Text(pickedImage?.name ?? "",style: const TextStyle(overflow: TextOverflow.ellipsis),)
            ],
          ),
        ),
        SizedBox(width: 10.dw,),
        Expanded(
          child: Column(
            children: [
              ElevatedButton(onPressed: showOptions1, child: Text("Shop Image",style: TextStyle(fontSize: 13.dw),)),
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
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(60.dw),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.red,
                        borderRadius: BorderRadius.circular(60.dw),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black.withOpacity(.3),
                            spreadRadius: 1.5.dw,
                            blurRadius: 10.dw,
                          ),
                        ]
                    ),
                    child: IconButton(
                      onPressed: () async {
                        if(pickedImage == null || pickedImage1 == null ){
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please select images")));
                        }
                        else {
                          await signupBloc.init("","",
                              nameController.text, phoneController.text,
                              emailController.text, cityController.text,
                              stateCode.value, pinCodeController.text,
                              addressController.text, "Lock Smith",
                              shopController.text, passwordController.text,"",
                              pickedImage?.path ,pickedImage1?.path );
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
    await _picker.pickImage(source: ImageSource.gallery, imageQuality: 20);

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
    await _picker.pickImage(source: ImageSource.camera, imageQuality: 20);
    setState(() {
      if(number == 1){
        pickedImage = image;
      }
      if(number == 2){
        pickedImage1 = image;
      }

    });
  }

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
  
}

class SearchableStateListNotifier extends ValueNotifier<List<StateCodeModel>> {
  SearchableStateListNotifier(super.value) {
    initialValue = value;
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
