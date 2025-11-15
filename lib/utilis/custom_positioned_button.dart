import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CustomPositionedButton extends StatelessWidget {
  const CustomPositionedButton({super.key, this.topPosition, this.leftPosition, this.rightPosition, this.bottomPosition, this.color, required this.onPressed, required this.backgraoundColor,required this.text});
 final double? topPosition;
 final double? leftPosition;
  final double? rightPosition;
  final double? bottomPosition;
  final Color? color;
  final Color backgraoundColor ;
final  VoidCallback? onPressed;
final String text;
  @override
  Widget build(BuildContext context) {
    return Positioned(
      left:leftPosition?.h ,
      right: rightPosition?.h,
      bottom: bottomPosition?.h,
      child: SizedBox(width: double.infinity,
      
        child: ElevatedButton(
           
          style: ElevatedButton.styleFrom(
            elevation: 0,
            backgroundColor: backgraoundColor,
            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ) /*  */,
          ),
        ),
      ),
    );
  }
}
