import 'package:flutter/material.dart';
import 'package:lab_flutter/shared/widget/text_widget.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class EmptySearchWidget extends StatelessWidget {
  const EmptySearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.shell,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.search_off_rounded,
            color: AppTheme.electricYellow,
            size: 48,
          ),
          const SizedBox(height: 12),
          TextWidget(
            text: 'No hay resultados para mostrar en este momento.',
            fontWeight: FontWeight.w600,
            textColor: Colors.white,
          ),
        ],
      ),
    );
  }
}
