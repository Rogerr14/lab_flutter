import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/presentation/splash/controller/splash_controller.dart';
import 'package:lab_flutter/presentation/splash/widget/lens_widget.dart';
import 'package:lab_flutter/presentation/splash/widget/mini_lens_widget.dart';
import 'package:lab_flutter/shared/widget/poke_ball_widget.dart';
import 'package:lab_flutter/presentation/splash/widget/status_dot_widget.dart';
import 'package:animate_do/animate_do.dart';
import 'package:lab_flutter/shared/widget/text_widget.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.pokeballRed,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(26),
            child: FadeIn(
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
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x26000000),
                      blurRadius: 28,
                      offset: Offset(0, 18),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: const [
                        Lens(size: 54, color: AppTheme.skyBlue),
                        SizedBox(width: 10),
                        MiniLens(color: AppTheme.electricYellow),
                        SizedBox(width: 8),
                        MiniLens(color: AppTheme.skyBlue),
                      ],
                    ),
                    const SizedBox(height: 22),
                    ZoomIn(
                      duration: const Duration(milliseconds: 700),
                      delay: const Duration(milliseconds: 150),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const PokeBall(),
                            const SizedBox(height: 18),
                            TextWidget(text: 'Bienvenido a tu',
                            textColor: Colors.white, fontWeight: FontWeight.w500,),
                            const SizedBox(height: 6),
                             TextWidget(text: 'Pokedex',
                            textColor: AppTheme.electricYellow, fontWeight: FontWeight.w800, sizeText: 40,),
                            const SizedBox(height: 10),
                            TextWidget(
                              text: 'Inicializando acceso de entrenadores y modulo de exploracion.',
                              textColor: Colors.white, fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SlideInUp(
                      duration: const Duration(milliseconds: 700),
                      delay: const Duration(milliseconds: 300),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const StatusDot(),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextWidget(
                              text: 'Cargando modulos de Pokedex',
                              textColor: Colors.white, fontWeight: FontWeight.w600,
                            ),
                            ),
                            Obx(
                              () => Text(
                                '${(controller.loading.value * 100).toInt()}%',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: const Color(0xFF9FE7F2),
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ],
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
    );
  }
}
