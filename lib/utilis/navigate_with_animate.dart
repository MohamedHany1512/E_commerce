import 'package:flutter/material.dart';

abstract class NavigateWithAnimate {
 static void navigateWithAnimation(BuildContext context, Widget page) {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final offsetAnimation = Tween(
            begin: const Offset(1, 0), // من اليمين للشمال
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut));

          final reverseOffsetAnimation = Tween(
            begin: Offset.zero,
            end: const Offset(1, 0),
          ).animate(CurvedAnimation(parent: secondaryAnimation, curve: Curves.easeInOut));

          return SlideTransition(
            position: offsetAnimation,
            child: SlideTransition(
              position: reverseOffsetAnimation,
              child: child,
            ),
          );
        },
      ),
    );
  }

}