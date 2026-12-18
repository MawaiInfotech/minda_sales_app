import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:minda_sales/bloc/checkinout_bloc.dart';
import 'package:minda_sales/bloc/find_location_bloc.dart';
import 'package:minda_sales/bloc/location_employee_list_bloc.dart';
import 'package:minda_sales/bloc/remark_type_bloc.dart';
import 'package:minda_sales/model/checkinout_model.dart';
import 'package:minda_sales/model/remark_type_model.dart';
import 'package:minda_sales/services/locartion_service.dart';
import 'package:minda_sales/state/checkinout_state.dart';
import 'package:minda_sales/state/find_location_state.dart';
import 'package:minda_sales/state/remark_type_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import '../bloc/feedback_user_type_bloc.dart';
import '../model/checkinout_list_model.dart';
import '../model/employee_list_model.dart';
import '../model/feedback_user_type_model.dart';
import '../prefbox.dart';
import '../services/feedback_service.dart';
import '../state/employee_list_state.dart';
import '../state/feedback_user_type_state.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';
import 'camera_screen.dart';

class CheckInCheckOutPage extends StatefulWidget {
  const CheckInCheckOutPage({super.key});

  @override
  State<CheckInCheckOutPage> createState() => _CheckInCheckOutPageState();
}

class _CheckInCheckOutPageState extends State<CheckInCheckOutPage> {
  ValueNotifier<String> userType = ValueNotifier("Select User Type");
  ValueNotifier<String> userTypeCode = ValueNotifier("");
  ValueNotifier<String> user = ValueNotifier("Select User");
  ValueNotifier<String> custCode = ValueNotifier("");
  ValueNotifier<String> remarkType = ValueNotifier("Select Remark Type");
  TextEditingController remarkController = TextEditingController();
  TextEditingController purposeController = TextEditingController();
  TextEditingController siteNameController = TextEditingController();

  late LocationService locationService;
  late FindLocationBloc findLocationBloc;
  late FeedbackUserTypeBloc feedbackUserTypeBloc;
  late CheckInOutBloc checkInOutBloc;
  late LocationEmployeeListBloc locationEmployeeListBloc;
  late RemarkTypeBloc remarkTypeBloc;
  late FeedbackService feedbackService;

  bool isNewSite = false;

  @override
  void initState() {
    super.initState();
    locationService = Provider.of<LocationService>(context, listen: false);
    feedbackService = Provider.of<FeedbackService>(context, listen: false);
    findLocationBloc = FindLocationBloc(locationService);
    feedbackUserTypeBloc = FeedbackUserTypeBloc(feedbackService);
    feedbackUserTypeBloc.init();
    locationEmployeeListBloc = LocationEmployeeListBloc(locationService);

    checkInOutBloc = CheckInOutBloc(locationService);
    checkInOutBloc.init(token, userCode);
    remarkTypeBloc = RemarkTypeBloc(locationService);
    remarkTypeBloc.init();
    Geolocator.requestPermission();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar("Daily Report"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<CheckInOutBloc, CheckInOutState>(
      bloc: checkInOutBloc,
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

  Widget _buildLoading(CheckInOutModel model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(CheckInOutModel model) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildUserTypeDropdown(),
          _buildEmployeeListBody(),
          isNewSite ? _buildNSField() : const SizedBox(),
          _buildPurposeField(),
          _buildRemarkTypeBody(),
          _buildDetailsTextField(),
          _buildButtonRow(model),
          _buildAttendanceList(model.data)
        ],
      ),
    );
  }

  /// Build User Type List Dialog

  InkWell _buildUserTypeDropdown() {
    return InkWell(
      onTap: () {
        _buildUserTypeListDialog();
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw), color: AppColors.blue),
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ValueListenableBuilder<String>(
            valueListenable: userType,
            builder: (context, value, child) => Text(
              userType.value,
              style: TextStyle(
                  color: (userType.value == "Select User Type")
                      ? AppColors.grey
                      : AppColors.black),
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
              style: TextStyle(fontSize: 20.dw, fontWeight: FontWeight.w500),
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

  BlocConsumer<FeedbackUserTypeBloc, FeedbackUserTypeState> _buildUserTypeDropdownBody() {
    return BlocConsumer<FeedbackUserTypeBloc, FeedbackUserTypeState>(
      bloc: feedbackUserTypeBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildUserTypeLoading,
            content: _buildUserTypeContent,
            success: _buildUserTypeContent,
            failed: (form, __) => _buildUserTypeContent(form));
      },
    );
  }

  Widget _buildUserTypeLoading(List<FeedbackUserTypeModel> model) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildUserTypeContent(List<FeedbackUserTypeModel> model) {
    final filteredList =
    model.where((item) => item.name.toLowerCase() != "other").toList();
    return SizedBox(
        width: ScreenSizeConfig.getFullWidth,
        height: 160.dw,
        child: ListView.builder(
            itemCount: filteredList.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      userType.value = filteredList[index].name;
                      userTypeCode.value = filteredList[index].code;
                      locationEmployeeListBloc.init(userTypeCode.value);
                      // feedbackUserListBloc.init(custCode.value);
                      // subUser.value ="Select Customer";
                      // subCustCode.value = "";
                      // if(custCode.value == "OT"){
                      //   setState(() {
                      //     isOther = true;
                      //   });
                      // }
                      // else{
                      //   setState(() {
                      //     isOther = false;
                      //   });
                      // }
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: EdgeInsets.all(5.0.dw),
                      child: Text(
                        filteredList[index].name,
                        style: TextStyle(fontSize: 15.dw),
                      ),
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
            }));
  }

  /// Build Employee List

  _buildEmployeeListBody() {
    return BlocConsumer<LocationEmployeeListBloc, EmployeeListState>(
      bloc: locationEmployeeListBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildEmployeeLoading,
            content: _buildEmployeeContent,
            success: _buildEmployeeContent,
            failed: (form, __) => _buildEmployeeContent(form));
      },
    );
  }

  Widget _buildEmployeeLoading(List<EmployeeListModel> model) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildEmployeeContent(List<EmployeeListModel> model) {
    return InkWell(
      onTap: () {
        _buildUserListDialog(model);
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw),
          color: AppColors.blue,
        ),
        child: Container(
          alignment: Alignment.centerLeft,
          height: 60.dh,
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
                  color: (user.value == "Select User")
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
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10.dw))),
            titlePadding:
                EdgeInsets.symmetric(horizontal: 20.dw, vertical: 5.dh),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 20.dw, vertical: 5.dh),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Select or search User",
                    style: TextStyle(
                        fontSize: 18.dw,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue),
                  ),
                ),
                SizedBox(height: 10.dw),
                TextFormField(
                  onChanged: listNotifier.filterBasedOn,
                  decoration: InputDecoration(
                    hintText: "search here...",
                    hintStyle: TextStyle(fontSize: 14.dw),
                    contentPadding: EdgeInsets.all(5.dw),
                    prefixIcon: Icon(
                      Icons.search,
                      color: AppColors.black,
                      size: 22.dw,
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.grey.shade300,
                        ),
                        borderRadius: BorderRadius.circular(30.dw)),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey.shade300),
                        borderRadius: BorderRadius.circular(30.dw)),
                  ),
                )
              ],
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                // height: 200.dw,
                child: ValueListenableBuilder<List<EmployeeListModel>>(
                    valueListenable: listNotifier,
                    builder: (context, list, widget) {
                      return ListView.builder(
                          itemCount: list.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    user.value = userTypeCode.value == "LS" ? list[index].name : list[index].firmName;
                                    custCode.value = list[index].custCode;
                                    if (custCode.value == "NS") {
                                      setState(() {
                                        isNewSite = true;
                                      });
                                    } else {
                                      setState(() {
                                        isNewSite = false;
                                      });
                                    }
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(
                                      "${userTypeCode.value == 'LS' ?list[index].name : list[index].firmName} - ${list[index].mobileNo}",
                                      style: TextStyle(fontSize: 15.dw),
                                    ),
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
                    })),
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

  _buildRemarkTypeBody() {
    return BlocConsumer<RemarkTypeBloc, RemarkTypeState>(
      bloc: remarkTypeBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildRemarkTypeLoading,
            content: _buildRemarkTypeContent,
            success: _buildRemarkTypeContent,
            failed: (form, __) => _buildRemarkTypeContent(form));
      },
    );
  }

  Widget _buildRemarkTypeLoading(List<RemarkTypeModel> model) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildRemarkTypeContent(List<RemarkTypeModel> model) {
    return InkWell(
      onTap: () {
        _buildRemarkTypeDialog(model);
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.all(10.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw), color: AppColors.blue),
        child: Container(
          alignment: Alignment.centerLeft,
          height: 60.dh,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0.dw),
          ),
          child: ValueListenableBuilder<String>(
            valueListenable: remarkType,
            builder: (context, value, child) => Text(
              remarkType.value,
              style: TextStyle(
                  color: (remarkType.value == "Select Remark Type")
                      ? AppColors.grey
                      : AppColors.black),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _buildRemarkTypeDialog(List<RemarkTypeModel> model) {
    final listNotifier = SearchableRemarkTypeNotifier(model);
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(10),
              ),
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                //  height: 200.dw,
                child: ValueListenableBuilder<List<RemarkTypeModel>>(
                    valueListenable: listNotifier,
                    builder: (context, list, widget) {
                      return ListView.builder(
                          itemCount: list.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    remarkType.value = list[index].meaning;
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(
                                      list[index].meaning,
                                      style: TextStyle(fontSize: 15.dw),
                                    ),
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
                    })),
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

  _buildPurposeField() {
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
      padding: EdgeInsets.all(1.dw),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.dw),
        color: AppColors.blue,
      ),
      child: Container(
        height: 60.dw,
        decoration: BoxDecoration(
            color: AppColors.white, borderRadius: BorderRadius.circular(10.dw)),
        child: TextField(
          controller: purposeController,
          decoration: InputDecoration(
              hintText: "Purpose of visit",
              hintStyle: TextStyle(fontSize: 15.dw),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 10.dw)),
        ),
      ),
    );
  }

  _buildNSField() {
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
      padding: EdgeInsets.all(1.dw),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw), color: AppColors.blue),
      child: Container(
        height: 50.dw,
        decoration: BoxDecoration(
            color: AppColors.white, borderRadius: BorderRadius.circular(10.dw)),
        child: TextField(
          controller: siteNameController,
          style: TextStyle(fontSize: 18.dw),
          decoration: InputDecoration(
              hintText: "Site Name",
              hintStyle: TextStyle(fontSize: 14.dw),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 10.dw)),
        ),
      ),
    );
  }

  _buildDetailsTextField() {
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      margin: EdgeInsets.all(10.dw),
      padding: EdgeInsets.all(1.dw),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.dw), color: AppColors.blue),
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.white, borderRadius: BorderRadius.circular(10.dw)),
        child: TextField(
          controller: remarkController,
          maxLines: 2,
          decoration: InputDecoration(
              hintText: "Enter Remark",
              hintStyle: TextStyle(fontSize: 14.dw),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(10.dw)),
        ),
      ),
    );
  }

  _buildButtonRow(CheckInOutModel model) {
    return Padding(
        padding: EdgeInsets.symmetric(vertical: 8.0.dw, horizontal: 10.dw),
        child:
            model.type == "I" ? _buildCheckOutButton() : _buildCheckInButton());
  }

  _buildCheckInButton() {
    return BlocConsumer<FindLocationBloc, FindLocationState>(
        bloc: findLocationBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(message ?? "Something")));
                checkInOutBloc.init(token, userCode);
                user.value = "Select User";
                custCode.value = "";
                remarkController.clear();
                siteNameController.clear();
                purposeController.clear();
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                  ),
                );
              },
              orElse: () {});
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return const CircularProgressIndicator();
          }, orElse: () {
            return Center(
              child: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(backgroundColor: AppColors.blue),
                  onPressed: () async {
                    try {
                      XFile? imagePicture = await launchCustomImagePicker(context);
                      if (imagePicture != null) {
                        _applyCheckIn("I", imagePicture.path);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("No image captured.")));
                      }
                    } catch (e, stack) {
                      debugPrint("Error during check-in image capture: $e\n$stack");
                    }

                  },
                  child: const Center(child: Text("Check In"))),
            );
          });
        });
  }

  _buildCheckOutButton() {
    return BlocConsumer<FindLocationBloc, FindLocationState>(
        bloc: findLocationBloc,
        listener: (_, state) {
          state.maybeWhen(
              success: (_, message) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(message ?? "Something")));
                checkInOutBloc.init(token, userCode);
                user.value = "Select User";
                custCode.value = "";
                remarkController.clear();
                siteNameController.clear();
                purposeController.clear();
              },
              failed: (_, message) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(message)));
              },
              orElse: () {});
        },
        builder: (context, state) {
          return state.maybeWhen(loading: (_) {
            return const Center(child: CircularProgressIndicator());
          }, orElse: () {
            return Center(
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange,
                  ),
                  onPressed: () async {
                    XFile? imagePicture =
                        await launchCustomImagePicker(context);
                    _applyCheckIn("O", imagePicture!.path);
                  },
                  child: const Center(child: Text("Check Out"))),
            );
          });
        });
  }

  _applyCheckIn(String type, file) async {
    await findLocationBloc.init(
        type,
        file,
        custCode.value,
        siteNameController.text,
        remarkController.text,
        remarkType.value,
        purposeController.text);
  }

  _buildAttendanceList(List<CheckInOutListModel> model) {
    return ListView.builder(
      physics: const ScrollPhysics(),
      shrinkWrap: true,
      itemCount: model.length,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: EdgeInsets.all(10.dw),
          child: Card(
            child: Row(
              children: [
                Container(
                    width: 3.dw,
                    height: 100.dw,
                    color: model[index].punchType == "I"
                        ? AppColors.blue
                        : AppColors.darkOrange),
                Padding(
                  padding: EdgeInsets.all(8.0.dw),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          _buildHeadingText("Time          :   "),
                          _buildText(model[index].officePunch)
                        ],
                      ),
                      Row(
                        children: [
                          _buildHeadingText("Type          :   "),
                          _buildText(model[index].punchTypeMain)
                        ],
                      ),
                      Row(
                        children: [
                          _buildHeadingText("Address    :   "),
                          _buildText(model[index].address)
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  _buildHeadingText(String text) {
    return Padding(
      padding: EdgeInsets.all(4.0.dw),
      child: Text(
        text,
        style: TextStyle(fontSize: 14.dw, fontWeight: FontWeight.bold),
      ),
    );
  }

  _buildText(String text) {
    return SizedBox(
        width: ScreenSizeConfig.dWidth / 2.2.dw,
        child: Text(
          text,
          style: TextStyle(fontSize: 12.dw),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ));
  }

  static Future<XFile?> launchCustomImagePicker(BuildContext context,
      {CameraDevice camera = CameraDevice.front}) async {
    PermissionStatus permission = await Permission.camera.status;
    if (permission.isGranted) {
      File? selectedFile = await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => CameraScreen(camera: camera),
        ),
      );
      if (selectedFile != null) {
        return XFile(selectedFile.path);
      } else {
        return null;
      }
    }

    if (permission.isDenied) {
      permission = await Permission.camera.request();
      if (permission.isGranted) {
        File? selectedFile = await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CameraScreen(camera: camera),
          ),
        );

        if (selectedFile != null) {
          return XFile(selectedFile.path);
        } else {
          return null;
        }
      }
      if (permission.isDenied ||
          permission.isPermanentlyDenied ||
          permission.isRestricted) {}
    }
    return null;
  }
}

class SearchableEmployeeListNotifier
    extends ValueNotifier<List<EmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
  }

  late List<EmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue
          .where((e) => e.name.toLowerCase().startsWith(query)
          || e.mobileNo.toLowerCase().startsWith(query)

          || e.firmName.toLowerCase().startsWith(query),

      )
          .toList();
    }
    notifyListeners();
  }
}

class SearchableRemarkTypeNotifier
    extends ValueNotifier<List<RemarkTypeModel>> {
  SearchableRemarkTypeNotifier(super.value) {
    initialValue = value;
    // print("INITIAL VALUE WAS $value");
  }

  late List<RemarkTypeModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue
          .where((e) => e.meaning.toLowerCase().startsWith(query)
      )
          .toList();
    }
    notifyListeners();
  }
}
