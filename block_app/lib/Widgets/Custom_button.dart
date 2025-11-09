import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {

   final String text;
   final VoidCallback onPressed;
   final Color? color; 
  
  const CustomButton({
    Key? key,
      required this.text,
      required this.onPressed,
      this.color,
    }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(20),
        backgroundColor: color ?? Color(0xffE36527),
        minimumSize: Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(15),
        )
      ),
      onPressed: onPressed, 
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontFamily: "Newsreader",
          fontWeight: FontWeight.w600,
          color: Colors.white
        ),
      ),

    );
  }
}