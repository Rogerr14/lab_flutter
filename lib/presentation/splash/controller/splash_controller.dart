import 'dart:async';
import 'package:get/get.dart';
import 'package:lab_flutter/routes/app_routes.dart';

class SplashController extends GetxController {
  Timer? _timer;
  final loading = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    _timer = Timer.periodic(const Duration(milliseconds: 200), (time) {
      loading.value += 0.10;

      if (loading.value >= 1) {
        loading.value = 1;
        time.cancel();
        if (Get.currentRoute == AppRoutes.splash) {
          Get.offNamed(AppRoutes.login);
        }
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
    _timer?.cancel();
  }
}
