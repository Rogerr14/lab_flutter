import 'package:flutter/material.dart';


class Lens extends StatelessWidget {
  const Lens({super.key, required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 5),
        gradient: RadialGradient(
          colors: [Colors.white.withValues(alpha: 0.92), color],
          center: const Alignment(-0.3, -0.3),
        ),
      ),
    );
  }
}
