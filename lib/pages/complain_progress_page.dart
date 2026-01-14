import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:minda_sales/bloc/add_complain_progress_bloc.dart';
import 'package:minda_sales/bloc/complain_progress_bloc.dart';
import 'package:minda_sales/prefbox.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/state/complain_progress_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../model/complain_progress_model.dart';
import '../services/login_service.dart';
import '../themes/app_colors.dart';
import 'package:file_picker/file_picker.dart';


class ComplainProgressPage extends StatefulWidget {
  final String complainId;
  final List<String>? images;
  final String? remark;

  const ComplainProgressPage(this.complainId, {super.key, this.images, this.remark});

  @override
  State<ComplainProgressPage> createState() => _ComplainProgressPageState();
}

class _ComplainProgressPageState extends State<ComplainProgressPage> {

  String status = "ACCEPT";
  late  String fileName="";

  List viewOnly = ["Customer", "Internal"];

  TextEditingController textController = TextEditingController();
  ValueNotifier<String> viewOnlyName = ValueNotifier("Customer");

  late LoginService loginService;
  late FeedbackService feedbackService;

  late AddComplainProgressBloc addComplainProgressBloc;

  late ComplainProgressBloc complainProgressBloc;

  bool fileUploaded = false;
  bool imageUploaded = false;
  XFile? pickedImage;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    feedbackService = Provider.of<FeedbackService>(context, listen: false);
    addComplainProgressBloc = AddComplainProgressBloc(feedbackService);
    complainProgressBloc = ComplainProgressBloc(feedbackService);
    complainProgressBloc.init(widget.complainId);
  }

  void openFiles() async {
    FilePickerResult? resultFile = await FilePicker.platform.pickFiles();
    if (resultFile != null) {
      PlatformFile file = resultFile.files.first;
      setState(() {
        fileName = file.path!;
        fileUploaded = true;
      });
    }
  }


  Future<void> pickImage() async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () async {
                Navigator.pop(context);
                final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery,imageQuality: 10);
                if (pickedFile != null) {
                  setState(() {
                    pickedImage = pickedFile;
                    imageUploaded = true;
                  });
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () async {
                Navigator.pop(context);
                final pickedFile = await ImagePicker().pickImage(source: ImageSource.camera,imageQuality: 10);
                if (pickedFile != null) {
                  setState(() {
                    pickedImage = pickedFile;
                    imageUploaded = true;
                  });
                }
              },
            ),
          ],
        );
      },
    );
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const AppTopBar("Complain Progress"),
      bottomNavigationBar: _buildBottomBar(),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<ComplainProgressBloc, ComplainProgressState>(
      bloc: complainProgressBloc,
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

  Widget _buildLoading(List<ComplainProgressModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<ComplainProgressModel> model) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.0.dw, horizontal: 15.dw),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if ((widget.images != null && widget.images!.isNotEmpty) || (widget.remark?.isNotEmpty ?? false))
            _buildHeader(),
          Expanded(
            child: ListView.builder(
              itemCount: model.length,
              itemBuilder: (BuildContext context, int index) {
                return IntrinsicHeight(
                  child: Row(
                    children: [
                      _buildStepper(model, index),
                      _buildList(model, index),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Remark :  ",
              style: TextStyle(
                fontSize: 16.dw,
                fontWeight: FontWeight.w500,
                color: AppColors.blue,
              ),
            ),
            Expanded(
              child: Text(
                "${widget.remark}",
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10.dh),
        SizedBox(
          height: 70.dh,
          child: ListView.builder(
            itemCount: widget.images?.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: (){
                  _buildFullImage1(widget.images![index]);
                },
                child: Container(
                  margin: EdgeInsets.only(right: 15.dw),
                  width: 70.dw,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.dw),
                    color: AppColors.grey.shade200,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.dw),
                    child: Image.network(
                      widget.images![index],
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Image.asset(
                        "assets/images/error.jpg",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Divider(height: 30.dh, thickness: 1, color: AppColors.grey.shade300),
      ],
    );
  }

  _buildFullImage1(String img){
    return  showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          titlePadding:  EdgeInsets.all(0.dw),
          contentPadding: EdgeInsets.all(20.dw),
          insetPadding: EdgeInsets.all(20.dw),
          title: Container(
            alignment: Alignment.topRight,
            child: IconButton(
              onPressed:(){
                Navigator.pop(context);
              },
              icon: const Icon(Icons.close),
            ),
          ),
          content:SizedBox(
              width: double.maxFinite,
              child: PhotoView(
                tightMode: true,
                imageProvider:  NetworkImage(img,),
              )
          ),
        )
    );
  }

  _buildStepper(List<ComplainProgressModel> model, int index){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.dw),
      child: Column(
        children: [
          Expanded(
            flex: 1,
            child: VerticalDivider(
              color: AppColors.red,
              thickness: 3.dw,
              width: 3.dw,
            ),
          ),
          index == model.length-1 ? Padding(
            padding:  EdgeInsets.all(2.0.dw),
            child: Image.asset("assets/images/half_circle.png",scale: 24.dw,),
          ) : Padding(
            padding:  EdgeInsets.all(2.dw),
            child: Image.asset("assets/images/circle.png",scale: 24.dw,),
          ),
          Expanded(
              flex : 4,
              child: VerticalDivider(
              color: AppColors.red,
              thickness: 3.dw,
              width: 3.dw,
          ),
          )
        ],
      ),
    );
  }

  _buildList(List<ComplainProgressModel> model, int index){
    return Expanded(
        child: Container(
          padding: EdgeInsets.all(10.dw),
          child: Column(
            children: [
              Text(model[index].subType,style: TextStyle(fontSize: 18.dw,color: AppColors.blue),),
              Text("${model[index].date} ${model[index].time}",style: TextStyle(fontSize: 14.dw,color: AppColors.grey.shade600),),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 1,child: Text("Remark",style: TextStyle(fontSize: 15.dw,fontWeight: FontWeight.w500),)),
                  const Text(":   "),
                  Expanded(flex: 3,child: Text(model[index].remark,style: TextStyle(fontSize: 15.dw,fontWeight: FontWeight.w500),)),
                ],
              ),
              SizedBox(height: 5.dh,),
              Row(
                children: [
                  Expanded(flex: 1,child: Text("Status",style: TextStyle(fontSize: 15.dw,fontWeight: FontWeight.w500),)),
                  const Text(":   "),
                  Expanded(flex: 3,child: Text(model[index].status,style: TextStyle(fontSize: 15.dw,fontWeight: FontWeight.w500),)),
                ],
              ),
              SizedBox(height: 5.dh,),
              model[index].pdf.isNotEmpty ?
              Row(
                children: [
                  Expanded(flex: 1,child: Text("File",style: TextStyle(fontSize: 15.dw,fontWeight: FontWeight.w500),)),
                  const Text(":   "),
                   Expanded(flex: 3,child: GestureDetector(
                     onTap: () async{
                       final url = model[index].pdf;
                       if (await canLaunchUrl(Uri.parse(url))) {
                       await launch(url);
                       } else {
                       throw 'Could not launch : $url';
                       }
                     },
                       child: const Text("View File",style: TextStyle(color: AppColors.blue),))),
                ],
              ) : Container(),
              SizedBox(height: 10.dh,),
              Row(
                children: [
                  Expanded(
                      child: Container(
                    height: 70.dh,
                    decoration: BoxDecoration(
                        color: AppColors.grey.shade200,
                        borderRadius: BorderRadius.circular(5.dw)
                    ),
                    child: InkWell(
                      onTap: (){
                        _buildFullImage(model, index);
                      },
                      child: Image.network(model[index].image,
                          errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
                            return Image.asset(
                              "assets/images/no_image.png",
                              fit: BoxFit.scaleDown,
                            );
                          }),
                    ),
                  )),
                  SizedBox(width: 10.dw,),
                  Expanded(
                      child: Container(
                    height: 70.dh,
                    decoration: BoxDecoration(
                        color: AppColors.grey.shade200,
                        borderRadius: BorderRadius.circular(5.dw),
                    ),
                    child: InkWell(
                      onTap: () async {
                        if(model[index].link.isEmpty){
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("No video found !", style: TextStyle(color: AppColors.white),)));
                        }
                        else{
                          final url = model[index].link;
                          if (await canLaunchUrl(Uri.parse(url))) {
                        await launch(url);
                        } else {
                        throw 'Could not launch : $url';
                        }
                        }
                      },
                        child: Icon(Icons.play_circle_outlined,size: 30.dw,),
                    ),
                  ))
                ],
              ),
            ],
          ),
        )
    );
  }

  _buildFullImage(List<ComplainProgressModel> model, int index){
    return  showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          titlePadding:  EdgeInsets.all(0.dw),
          contentPadding: EdgeInsets.all(20.dw),
          insetPadding: EdgeInsets.all(20.dw),
          title: Container(
            alignment: Alignment.topRight,
            child: IconButton(onPressed:()
            {
              Navigator.pop(context);
            },
                icon: const Icon(Icons.close),),),
          content:SizedBox(
              width: double.maxFinite,
              child: PhotoView(
                tightMode: true,
                imageProvider:  NetworkImage(model[index].image,),
              )
          ),
        )
    );
  }



  addComplain() async{
    await addComplainProgressBloc.init(
      fileName,
        pickedImage?.path,
        widget.complainId,
        userCode == "E1744" ? status : "",
        textController.text,
      viewOnlyName.value == "Customer" ? "C" : "I"
    );
    final state= addComplainProgressBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: AppColors.white),)));
          complainProgressBloc.init(widget.complainId);
          textController.clear();
          viewOnlyName.value = "Customer";
          setState(() {
            fileUploaded = false;
            imageUploaded = false;
          });

        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }

  addComplain1() async{
    await addComplainProgressBloc.init1(
        fileName,
        "",
        widget.complainId,
        userCode == "E1744" ? status : "",
        textController.text,
        viewOnlyName.value == "Customer" ? "C" : "I"
    );
    final state= addComplainProgressBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: AppColors.white),)));
          complainProgressBloc.init(widget.complainId);
          textController.clear();
          viewOnlyName.value = "Customer";
          setState(() {
            fileUploaded = false;
            imageUploaded = false;
          });

        },
        failed: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: (){

        });
  }

  _buildTextField( String hintText,TextEditingController controller) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.dw)
        ),
        child: TextField(
          style: TextStyle(
              fontSize: 15.dw
          ),
          controller: controller,
          decoration: InputDecoration(
              enabledBorder: _border(),
              focusedBorder: _focusedBorder(),
              contentPadding:  EdgeInsets.symmetric(horizontal:10.dw),
              hintText: hintText,
              hintStyle:  TextStyle(fontSize: 16.dw, color: AppColors.grey),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () => openFiles(),
                  icon: Icon(
                    fileUploaded ? Icons.check_circle : Icons.upload_file,
                    color: fileUploaded ? Colors.green : null,
                  ),
                ),
                IconButton(
                  onPressed: () => pickImage(),
                  icon: Icon(
                    imageUploaded ? Icons.check_circle : Icons.image,
                    color: imageUploaded ? Colors.green : null,
                  ),
                ),
              ],
            ),


          ),

        ),
      ),
    );
  }

  _border(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.blue, width: 1.dw),
        borderRadius: BorderRadius.circular(30.dw));
  }

  _focusedBorder(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.blue, width: 1.dw),
        borderRadius: BorderRadius.circular(30.dw));
  }

  _buildBottomBar(){
    return SafeArea(
      child: Container(
        color: AppColors.white,
        padding: MediaQuery.of(context).viewInsets,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              userCode == "E1744" ? _buildRadioButtonRow() : Container(),
              // Padding(
              //   padding: EdgeInsets.all(8.0.dw),
              //   child: Row(
              //     children: [
              //       _buildUploadFileButton(),
              //       SizedBox(
              //           width: 200.dw,
              //           child: Text(fileName, overflow: TextOverflow.ellipsis,maxLines: 2,)),
              //
              //     ],
              //   ),
              // ),
              userType == "E" ? _buildViewByDropdown() : Container(),
              _buildTextFieldRow()
            ],
          ),
        ),
      ),
    );
  }

  _buildViewByDropdown(){
    return InkWell(
      onTap: (){
        _buildTypeListDialog();
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.only(left:10.dw,right: 10.dw,bottom: 10.dw),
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
            valueListenable: viewOnlyName,
            builder: (context, value, child) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  viewOnlyName.value,
                  style: const TextStyle(color: AppColors.black),
                ),
                const Icon(Icons.arrow_drop_down),
              ],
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
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            title: Text(
              "Select User Type",
              style:
              TextStyle(fontSize: 20.dw, fontWeight: FontWeight.w500),
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                //   height: 160.dw,
                child:ListView.builder(
                    itemCount: viewOnly.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {
                              viewOnlyName.value = viewOnly[index];
                              Navigator.pop(context);
                            },
                            child: Container(
                              padding: EdgeInsets.all(5.0.dw),
                              width: double.infinity,
                              child: Text(viewOnly[index],style: TextStyle(fontSize: 15.dw),),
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

  _buildRadioButtonRow(){
    return  SizedBox(
      width: MediaQuery.of(context).size.width*0.7,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              Radio(
                value: "ACCEPT",
                groupValue: status,
                onChanged: ( value) {
                  setState(() {
                    status = value!;
                  });
                },
              ),
              const Text("ACCEPT"),
            ],
          ),
          Row(
            children: [
              Radio(
                value: "REJECTED",
                groupValue: status,
                onChanged: ( value) {
                  setState(() {
                    status = value!;
                  });
                },
              ),
              const Text("REJECTED"),
            ],
          ),

        ],
      ),
    );
  }

  _buildTextFieldRow(){
    return Padding(
      padding:  EdgeInsets.only(bottom: 10.0.dw,left: 10.dw),
      child: Row(
        children: [
          _buildTextField("Enter Text...", textController),
          ElevatedButton(
              onPressed: (){
                 // print(pickedImage?.path);
                 // print(fileName);
                pickedImage?.path == null ? addComplain1() :addComplain();
              },
              style: ElevatedButton.styleFrom(
                  shape: const CircleBorder()
              ),
              child: Padding(
                padding:  EdgeInsets.all(12.0.dw),
                child: Icon(Icons.send_sharp,size: 28.dw,),
              ))
        ],
      ),
    );
  }


}
