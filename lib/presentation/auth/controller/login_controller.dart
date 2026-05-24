import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/routes/app_routes.dart';
import 'package:lab_flutter/services/modal_service.dart';

class LoginController extends GetxController {
  final userController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final obscurePassword = false.obs;

  @override
  void onClose() {
    userController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  Future<void> login() async {
    final user = userController.text.trim();
    final password = passwordController.text.trim();

    if (user.isEmpty || password.isEmpty) {
      ModalService.showInfo(
        title: 'Campos incompletos',
        message: 'Ingresa tu usuario y tu clave para continuar.',
      );
      return;
    }

    isLoading.value = true;
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    isLoading.value = false;
    if(user == 'flutter' && password == 'flutter'){
      Get.offNamed(AppRoutes.home);
    }else{
      ModalService.showError(title: 'Credenciales no válidas', message: 'El usuario y/o la contraseña no son correctas');
    }
  }
}
