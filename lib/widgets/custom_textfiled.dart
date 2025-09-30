import 'package:flutter/material.dart';

class CustomTextFormFiled extends StatelessWidget {
  CustomTextFormFiled({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.keyboardType,
    this.onChanged,
    this.obscureText,
    this.controller,
    this.validator,
  });
  final String hintText;
  final String labelText;
  final TextInputType keyboardType;
  Function(String)? onChanged;
  bool? obscureText;
  TextEditingController? controller = TextEditingController();
  String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
       validator: validator,
      controller: controller,
      obscureText: obscureText ?? false,
      onChanged: onChanged,
      style: TextStyle(fontSize: 16),
      textAlign: TextAlign.right,
      textDirection: TextDirection.rtl,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        filled: true,
        fillColor: Color.fromARGB(193, 53, 44, 84),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(80),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Color(0xffD1BCFD), width: 2),
        ),
        focusColor: Color(0xff141625),

        hintText: hintText,
        hintTextDirection: TextDirection.rtl,
        hintStyle: TextStyle(fontSize: 14),
        label: Text(labelText, style: TextStyle(fontSize: 16)),
        
      ),
    );
  }
}
