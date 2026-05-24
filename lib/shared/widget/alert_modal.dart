import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/shared/widget/text_widget.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class AlertModal extends StatelessWidget {
  final String title;
  final String message;
  final Icon iconAlert;
  final String buttonText;
  const AlertModal({
    super.key,
    required this.iconAlert,
    required this.title,
    required this.message,
    required this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppTheme.shell,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            iconAlert,
            const SizedBox(height: 18),
            TextWidget(text: title, textColor: Colors.white),
            const SizedBox(height: 10),
            TextWidget(text: message, textColor: Colors.white70,),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: Get.back, child: Text(buttonText), style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.electricYellow
            ),),
          ],
        ),
      ),
    );
  }
}



class LoadingDialog extends StatelessWidget {
  const LoadingDialog({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppTheme.shell,
      insetPadding: const EdgeInsets.symmetric(horizontal: 42),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 32,
              height: 32,
              child: CircularProgressIndicator(color: AppTheme.electricYellow),
            ),
            const SizedBox(height: 18),
            TextWidget(text: message, textColor: Colors.white70, fontWeight: FontWeight.w500,)
          ],
        ),
      ),
    );
  }
}
