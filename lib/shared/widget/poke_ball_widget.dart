import 'package:flutter/material.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class PokeBall extends StatelessWidget {
  const PokeBall({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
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
