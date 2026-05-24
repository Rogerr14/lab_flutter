import 'package:flutter/material.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class TextFormFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final bool obscureText;
  final Color colorText;
  final String hintText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType textInputType;
  final Function(String)? onChanged;

  const TextFormFieldWidget({
    super.key,
    required this.controller,
    this.obscureText = false,
    this.hintText = '',
    this.prefixIcon,
    this.textInputType = TextInputType.text,
    this.suffixIcon,  this.colorText = AppTheme.mist,  this.onChanged ,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: textInputType,
      style: TextStyle(
        color: colorText
      ),
      onChanged: onChanged,
      decoration: InputDecoration(
        
        hintText: hintText,
        hintStyle: TextStyle(
          color: Colors.grey
        ),
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: AppTheme.electricYellow,) : null,
        suffixIcon: suffixIcon,
      ),
    );
  }
}