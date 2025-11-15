import 'package:ecommerce2/features/auth/login/login.dart';
import 'package:ecommerce2/utilis/custom_gradient_color.dart';
import 'package:ecommerce2/utilis/custom_positioned.dart';
import 'package:ecommerce2/utilis/custom_positioned_button.dart';
import 'package:ecommerce2/utilis/images.dart';
import 'package:flutter/material.dart';

class StartingScreen extends StatelessWidget {
  const StartingScreen({super.key});

  void _navigateWithAnimation(BuildContext context, Widget page) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final offsetAnimation =
              Tween(begin: const Offset(1, 0), end: Offset.zero).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          );
          return SlideTransition(position: offsetAnimation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const CustomGradientColor(),

          // العناصر المتوزعة
          CustomPositioned(imagePath: Images.cyber, topPosition: 10, leftPosition: 7.5),
          CustomPositioned(imagePath: Images.inTech, topPosition: 22, leftPosition: 7.5),
          CustomPositioned(imagePath: Images.freeShipping, topPosition: 29, leftPosition: 7.5),
          CustomPositioned(imagePath: Images.laptop, topPosition: 32, leftPosition: 4),
          CustomPositioned(imagePath: Images.light, topPosition: 15, rightPosition: 5),
          CustomPositioned(imagePath: Images.phone, topPosition: 42, rightPosition: 5),
          CustomPositioned(imagePath: Images.watch, topPosition: 56, leftPosition: 3),
          CustomPositioned(imagePath: Images.headPhone, topPosition: 30, rightPosition: 5),
          CustomPositioned(imagePath: Images.airpod, topPosition: 61, leftPosition: 12),
          CustomPositioned(imagePath: Images.zoom, topPosition: 61, rightPosition: 5),
          CustomPositioned(imagePath: Images.t, topPosition: 75, rightPosition: 10, leftPosition: 10),

          // الأزرار
          CustomPositionedButton(
            text: 'Login',
            backgraoundColor: Colors.white,
            rightPosition: 3,
            leftPosition: 3,
            bottomPosition: 15,
            color: Colors.black,
            onPressed: () {
              _navigateWithAnimation(context, const Login()); 
              // 👆 بدل Placeholder حط صفحة الـ Login
            },
          ),
        
        ],
      ),
    );
  }
}
