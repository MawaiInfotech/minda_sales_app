import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    required this.onSearchChanged,
    required this.hintText,
    this.text = '',
    this.error,
    this.isPassword = false,
    this.borderColor = AppColors.black,
    Key? key,
    required this.icon,
  }) : super(key: key);

  final void Function(String) onSearchChanged;
  final String hintText;
  final String? error;
  final bool isPassword;
  final Color borderColor;
  final IconData icon;
  final String text;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final controller = TextEditingController();

  @override
  void initState() {
    controller.text = widget.text;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 8.0.dh),
          child: TextField(
            controller: controller,
            onChanged: widget.onSearchChanged,
            obscureText: widget.isPassword,
            decoration: InputDecoration(
                prefixIcon: Icon(
                  widget.icon,
                  color: AppColors.black,
                ),
                enabledBorder: _border(),
                focusedBorder: _border(),
                contentPadding: EdgeInsets.all(10.dw),
                hintText: widget.hintText,
                hintStyle: TextStyle(fontSize: 16.dw, color: AppColors.grey)),
          ),
        ),

        _buildErrorText()
      ],
    );
  }

  _buildErrorText() {
    if (widget.error == null) return SizedBox(height: 10.dh);
    return Padding(
      padding: EdgeInsets.only(top: 20.dh, left: 15.dw, bottom: 10.dh),
      child: Text(widget.error!, style: const TextStyle(color: Colors.red)),
    );
  }

  _border() =>  OutlineInputBorder(
      borderSide:  BorderSide(color: AppColors.grey, width: 2.dw),
      borderRadius: BorderRadius.circular(35.dw));
}
