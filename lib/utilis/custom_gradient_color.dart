import 'package:flutter/material.dart';

class CustomGradientColor extends StatelessWidget {
  const CustomGradientColor({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
          decoration: const BoxDecoration(
            
            gradient: LinearGradient(
              begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: <Color>[
              Color(0xff99068D),
              Color(0xff88078D),
              Color(0xff4D0A8E),
            ])          
          ),
          child:  SizedBox(),
      );
}}