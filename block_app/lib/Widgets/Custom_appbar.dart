import 'package:flutter/material.dart';

class CustomAppbar extends StatelessWidget {

  final String tittle;
  final bool isShowBackButton;
  final Color backgroundColor;
  final Color textColor;

  const CustomAppbar({
    required this.tittle,
    this.isShowBackButton =false,
    this.backgroundColor =Colors.black,
    this.textColor =Colors.white,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: backgroundColor,
        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
//////////////// --------------------------- Back Button --------------------///////////////////////
         if(isShowBackButton)
         GestureDetector(
          onTap: () =>
            Navigator.pop(context),
            child: Icon(Icons.arrow_back,color: textColor),
         )else
         SizedBox(
          width: 20,
         ),
///////////// ------------------------------ tittle ---------------------------------///////////////
          Expanded(
            child: Text(
              tittle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            ),

            SizedBox(
              width: 24,
            ),
                        
          ],
        ),
      ),
    );
  }
}