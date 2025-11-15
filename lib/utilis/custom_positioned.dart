import 'package:flutter/material.dart';

import 'package:responsive_sizer/responsive_sizer.dart';

class CustomPositioned extends StatelessWidget {
  const CustomPositioned({super.key, required this.imagePath,  this.topPosition,  this.leftPosition,  this.rightPosition,  this.bottomPosition,  this.width,  this.height});
final String imagePath ;
final double? topPosition;
final double? leftPosition;
final double? rightPosition;
final double? bottomPosition;
final double? width ;
final double? height;
  @override
  Widget build(BuildContext context) {
    return  Positioned(
      width: width?.w,
      height: height?.h,
                  top: topPosition?.h,
                  left: leftPosition?.h,
                  right: rightPosition?.h,
                  bottom: bottomPosition?.h,
                  child: Image.asset(
                    imagePath,
                 
                  ),
                );
  }
}