import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.onPressed, required this.text, this.textColor, required this.backgraoundColor});
final VoidCallback onPressed;
final String text;
final Color? textColor;
final Color backgraoundColor ;
  @override
  Widget build(BuildContext context) {
    return       ElevatedButton(
            onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: backgraoundColor, 
                  padding: EdgeInsets.symmetric(horizontal: 90, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(text, style: TextStyle(fontSize: 18,color: textColor)),
              );
  }
}