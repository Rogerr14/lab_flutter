import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/presentation/auth/controller/login_controller.dart';
import 'package:lab_flutter/presentation/splash/widget/lens_widget.dart';
import 'package:lab_flutter/presentation/splash/widget/mini_lens_widget.dart';
import 'package:lab_flutter/shared/widget/poke_ball_widget.dart';
import 'package:lab_flutter/presentation/splash/widget/status_dot_widget.dart';
import 'package:lab_flutter/shared/widget/text_form_field_widget.dart';
import 'package:lab_flutter/shared/widget/text_widget.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pokeballRed,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 44,
              ),
              child: Center(
                child: FadeInUp(
                  duration: const Duration(milliseconds: 500),
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 420),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.nightBlue, AppTheme.shell],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x26000000),
                          blurRadius: 28,
                          offset: Offset(0, 18),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Lens(size: 53, color: AppTheme.skyBlue),
                            SizedBox(width: 10),
                            MiniLens(color: AppTheme.electricYellow),
                            SizedBox(width: 8),
                            MiniLens(color: AppTheme.skyBlue),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const StatusDot(),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextWidget(
                                      text: 'Inicia sesión',
                                      textColor: Colors.white,
                                      sizeText: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              TextWidget(
                                text: 'Tu biblioteca del mundo Pokemón',
                                fontWeight: FontWeight.bold,
                                textColor: Colors.white,
                              ),
                              const SizedBox(height: 16),
                              Center(
                                child: TextWidget(
                                  text: 'Pokedex',
                                  fontWeight: FontWeight.bold,
                                  textColor: AppTheme.electricYellow,
                                  sizeText: 40,
                                ),
                              ),
                              const SizedBox(height: 18),
                              TextWidget(
                                text: 'Ingresa tu usuario',
                                fontWeight: FontWeight.w800,
                                textColor: AppTheme.mist,
                                sizeText: 14,
                              ),
                              const SizedBox(height: 8),
                              TextFormFieldWidget(
                                prefixIcon: Icons.alternate_email,
                                controller: controller.userController,
                                hintText: 'usuario',
                              ),
                              const SizedBox(height: 8),
                              TextWidget(
                                text: 'Ingresa tu contraseña',
                                fontWeight: FontWeight.w800,
                                textColor: AppTheme.mist,
                                sizeText: 14,
                              ),
                              TextFormFieldWidget(
                                prefixIcon: Icons.lock,
                                hintText: 'Ingresa tu clave',
                                controller: controller.passwordController,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 18),
                        Obx(
                          () => ElevatedButton(
                            onPressed: controller.isLoading.value
                                ? null
                                : controller.login,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.electricYellow,
                            ),
                            child: controller.isLoading.value
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                    ),
                                  )
                                : const TextWidget(
                                    text: 'Entrar al Centro Pokemon',
                                    fontWeight: FontWeight.w800,
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
