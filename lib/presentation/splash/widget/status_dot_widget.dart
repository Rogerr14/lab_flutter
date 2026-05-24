import 'package:flutter/material.dart';

class StatusDot extends StatelessWidget {
  const  StatusDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: const BoxDecoration(
        color: Color(0xFF38D96F),
        shape: BoxShape.circle,
      ),
    );
  }
}
