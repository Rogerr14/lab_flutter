import 'package:flutter/material.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class TextWidget extends StatelessWidget {
  final String text;
  final Color textColor;
  final double sizeText;
  final FontWeight fontWeight;
  const TextWidget({super.key, required this.text, this.textColor = AppTheme.mist, this.sizeText = 16, this.fontWeight = FontWeight.w300});

  @override
  Widget build(BuildContext context) {
    return Text(
      text, style: TextStyle(
        fontSize: sizeText,
        color: textColor,
        fontWeight: fontWeight
      ),
    );
  }
}
