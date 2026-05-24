

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/shared/widget/alert_modal.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class ModalService {


   static const String _loadingTag = 'app_loading_dialog';
   static bool _isLoadingVisible = false;

  static void showInfo({
    required String title,
    required String message,
    String buttonText = 'Entendido',
  }) {
    hideLoading();

    Get.dialog<void>(
      AlertModal(
        title: title,
        message: message,
        iconAlert: Icon(Icons.warning, color: AppTheme.electricYellow,size: 30,),
        buttonText: buttonText,
      ),
    );
  }

  static void showError({
    required String title,
    required String message,
    String buttonText = 'Cerrar',
  }) {
    hideLoading();

    Get.dialog<void>(
      AlertModal(
        title: title,
        message: message,
        iconAlert: Icon(Icons.error, color: AppTheme.pokeballRed, size: 30,),
        buttonText: buttonText,
      ),
    );
  }

 static Future<void> showLoading({String message = 'Cargando...'}) async {
    await hideLoading();
    _isLoadingVisible = true;

    Get.dialog<void>(
      LoadingDialog(message: message),
      barrierDismissible: false,
      name: _loadingTag,
    ).whenComplete(() {
      _isLoadingVisible = false;
    });
  }

   static Future<void> hideLoading() async {
    if (_isLoadingVisible && (Get.isDialogOpen ?? false)) {
      _isLoadingVisible = false;
      Get.back();
    }
  }
}
