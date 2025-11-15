import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key, required this.text, this.color, this.fontSize});
final String text;
final Color? color;
final double? fontSize;
  @override
  Widget build(BuildContext context) {
    return  Text(
       maxLines: 2,
      text,
      style:  TextStyle(
        
         overflow: TextOverflow.ellipsis,
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        color: color,

      )
    );
  }
}