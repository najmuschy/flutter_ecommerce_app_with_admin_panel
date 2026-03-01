import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int maxLines;
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(hintText: hintText, border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(
        color: Colors.green,
        width: 10
      ))),
      validator: (value){
        if(value == null || value.isEmpty){
          return 'Please enter $hintText';
        }
        return null;
      },
    );
  }
}
