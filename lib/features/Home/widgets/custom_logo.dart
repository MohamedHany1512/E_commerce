import 'package:ecommerce2/utilis/custom_gradient_color.dart';
import 'package:ecommerce2/utilis/custom_positioned.dart';
import 'package:ecommerce2/utilis/images.dart';
import 'package:flutter/material.dart';

class CustomLogo extends StatelessWidget {
  const CustomLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: CustomGradientColor(),
                      ),
                      CustomPositioned(
                        imagePath: Images.cyber,
                        height: 4,
                        leftPosition: 1.5,
                        topPosition: 1.5,
                      ),
                      CustomPositioned(
                        imagePath: Images.inTech,
                        height: 4,
                        rightPosition: 25,
                        topPosition: 7,
                      ),
                      CustomPositioned(
                        imagePath: Images.freeShipping,
                        height: 4,
                        topPosition: 11,
                        rightPosition: 19,
                      ),

                      CustomPositioned(
                        imagePath: Images.phone,
                        height: 15,
                        rightPosition: 0,
                      ),

                      CustomPositioned(
                        imagePath: Images.airpod,
                        height: 10,
                        topPosition: 13,
                        rightPosition: 0,
                      ),
                      CustomPositioned(
                        imagePath: Images.zoom,
                        height: 10,
                        rightPosition: 10,
                        leftPosition: 10,
                      ),
                      CustomPositioned(
                        imagePath: Images.t,
                        rightPosition: 0,
                        leftPosition: 0,
                        topPosition: 23,
                      ),
                    ],
                  );
  }
}