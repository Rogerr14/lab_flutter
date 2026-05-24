import 'package:flutter/material.dart';
import 'package:lab_flutter/presentation/poke_info/controller/poke_info_controller.dart';
import 'package:lab_flutter/shared/widget/text_widget.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class ErrorAlertWidget extends StatelessWidget {
  const ErrorAlertWidget({super.key, required this.controller});

final PokeInfoController controller;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 54,
              color: AppTheme.electricYellow,
            ),
            const SizedBox(height: 12),
            TextWidget(
              text: 'No pudimos cargar este pokemon',
              textColor: AppTheme.mist,
            ),
            const SizedBox(height: 16,),
            ElevatedButton(onPressed: controller.getPokemonDetail , child: Text('Reintentar'))
          ],
        ),
      ),
    );
  }
}
