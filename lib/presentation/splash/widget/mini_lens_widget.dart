import 'package:flutter/material.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class MiniLens extends StatelessWidget {
  const MiniLens({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _DexBall extends StatelessWidget {
  const _DexBall();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 104,
      height: 104,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppTheme.nightBlue, width: 4),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            children: [
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppTheme.pokeballRed,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(999),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFFF8F8F8),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(999),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Container(height: 5, color: AppTheme.nightBlue),
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: const Color(0xFFF9D548),
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.nightBlue, width: 4),
            ),
          ),
        ],
      ),
    );
  }
}
