import 'package:flutter/material.dart';

import '../../styles/myAppColor.dart';

typedef Validator = String? Function(String?);

class CustomTextFormField extends StatelessWidget {
  String label;
  TextEditingController controller;
  TextInputType keyboardType;
  IconData? sufIcon;
  void Function()? onPressed;

  Validator validator;
  bool obscureText;

  CustomTextFormField(
      {super.key,
        required this.label,
        required this.controller,
        this.keyboardType = TextInputType.text,
        required this.validator,
        this.sufIcon,
        this.onPressed,
        this.obscureText = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.01),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        child: TextFormField(
          cursorColor: MyAppColors.primary,
          decoration: InputDecoration(
            filled: true,
            fillColor: MyAppColors.darkBackground,

            contentPadding: EdgeInsets.symmetric(
                vertical: 20,
                horizontal: 16,
          ),

            label: Text(label, style: TextStyle(color: MyAppColors.grey,fontSize:14 ),),
            border: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: MyAppColors.darkBackground,
                ),
                borderRadius: BorderRadius.all(
                    Radius.circular(MediaQuery.of(context).size.width * 0.022))),
            enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: MyAppColors.darkBackground,
                ),
                borderRadius: BorderRadius.all(
                    Radius.circular(MediaQuery.of(context).size.width * 0.022))),
            focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: MyAppColors.primary,
                ),
                borderRadius: BorderRadius.all(
                    Radius.circular(MediaQuery.of(context).size.width * 0.04))),
            errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                    MediaQuery.of(context).size.width * 0.022),
                borderSide: BorderSide(color: MyAppColors.error)),
            suffixIcon: IconButton(
              onPressed: onPressed,
              icon: Icon(sufIcon),
              color: MyAppColors.black
            ),
          ),
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          obscureText: obscureText,
          style: TextStyle(color: MyAppColors.grey,fontSize: 18),
        ),
      ),
    );
  }
}