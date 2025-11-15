import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
   CustomTextField({super.key, required this.labelText, required this.icon, required this.controller});
  final TextEditingController controller ;
  final String labelText;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding:  EdgeInsets.all(40),
      child: TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter the $labelText';
          }
          return null;
        },
                controller: controller,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: labelText,
                  prefixIcon: Icon(icon),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
    );
  }
}