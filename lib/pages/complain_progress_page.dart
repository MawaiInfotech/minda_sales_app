import 'package:flutter/material.dart';
import 'package:minda_sales/bloc/add_complain_progress_bloc.dart';
import 'package:minda_sales/services/feedback_service.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../services/login_service.dart';
import '../themes/app_colors.dart';

class ComplainProgressPage extends StatefulWidget {
   ComplainProgressPage(this.complainId,{super.key});

  String complainId;

  @override
  State<ComplainProgressPage> createState() => _ComplainProgressPageState();
}

class _ComplainProgressPageState extends State<ComplainProgressPage> {

  String status = "PENDING";

  TextEditingController textController = TextEditingController();

  late LoginService loginService;
  late FeedbackService feedbackService;

  late AddComplainProgressBloc addComplainProgressBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    feedbackService = Provider.of<FeedbackService>(context, listen: false);
    loginService =  Provider.of<LoginService>(context, listen: false);
    addComplainProgressBloc = AddComplainProgressBloc(feedbackService, loginService);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar("Complain Progress"),
      bottomNavigationBar: _buildBottomBar(),
      body: Column(),
    );
  }

  _buildBottomBar(){
    return Container(
      color: AppColors.white,
     // height: 100.dh,
       padding: MediaQuery.of(context).viewInsets,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           _buildRadioButtonRow(),
            _buildTextFieldRow()
          ],
        ),
      ),
    );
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
                value: "PENDING",
                groupValue: status,
                onChanged: ( value) {
                  setState(() {
                    status = value!;
                  });
                },
              ),
              const Text("PENDING"),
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
       // mainAxisSize: MainAxisSize.min,
        children: [
          _buildTextField("Enter Text..", textController),
          ElevatedButton(
              onPressed: (){
                addComplain();
              },
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder()
              ),
              child: Icon(Icons.send_sharp,size: 25.dw,))
        ],
      ),
    );
  }

  addComplain() async{
    await addComplainProgressBloc.init(widget.complainId, status, textController.text);
    final state= addComplainProgressBloc.state;
    state.maybeWhen(
        success: (model, message){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message!, style: const TextStyle(color: Colors.white),)));
          Navigator.pop(context);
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
              hintStyle:  TextStyle(fontSize: 16.dw, color: AppColors.grey)),
        ),
      ),
    );
  }

  _border(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.blue.shade100, width: 1.dw),
        borderRadius: BorderRadius.circular(30.dw));
  }

  _focusedBorder(){
    return OutlineInputBorder(
        borderSide:  BorderSide(color: AppColors.blue, width: 1.dw),
        borderRadius: BorderRadius.circular(30.dw));
  }

}
