import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import '../themes/app_colors.dart';

class DeleteAccountPage extends StatefulWidget {
  const DeleteAccountPage({super.key});

  @override
  State<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends State<DeleteAccountPage> {
  TextEditingController userCodeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar("Delete Account"),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildTextField(),
            ElevatedButton(
                onPressed: () {
                  if (userCodeController.text.isNotEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text(
                            "Your account deletion request is in process now."
                                "You will receive email when it's done.")));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please Enter your user code")));
                  }
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.green,
                    fixedSize: Size(200.dw, 40.dh)),
                child: const Text("Delete Account"))
          ],
        ),
      ),
    );
  }

  _buildTextField() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20.0.dw),
        child: SizedBox(
            width: 300.dw,
            child: TextFormField(
                controller: userCodeController,
                decoration: InputDecoration(
                  label: const Text("Enter User Code"),
                  hintText: "Enter User Code",
                  enabledBorder: _border(),
                  focusedBorder: _border(),
                ))),
      ),
    );
  }

  _border() => OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.grey, width: 2.dw),
      borderRadius: BorderRadius.circular(10.dw));
}
