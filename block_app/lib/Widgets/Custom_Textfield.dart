import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final String hinttext;
  final TextEditingController controller;
  final bool obsecureText;
  final TextInputType keyboardType;

 
  const CustomTextfield({
    Key ? key,
    required this.hinttext,
    required this.controller,
    this.obsecureText =false,
    this.keyboardType =TextInputType.text,
  }) :super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obsecureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hinttext,
        filled: true,
        fillColor: Color(0xFF2A2A2A),
        hintStyle: TextStyle(
          color: Colors.grey,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
      style: TextStyle(
        color: Colors.white,
      ),
    );
  }
}