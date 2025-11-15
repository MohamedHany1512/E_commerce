import 'package:ecommerce2/features/auth/login/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomListViewButton extends StatelessWidget {
  const CustomListViewButton({super.key, required this.text, required this.onPressed});
final String text;
final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.grey, width: 1),
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: CustomText(text: text, color: Colors.black),
    );
  }
}
