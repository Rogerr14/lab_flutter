import 'package:get/get.dart';
import 'package:lab_flutter/presentation/auth/controller/login_controller.dart';
import 'package:lab_flutter/presentation/auth/view/login_page.dart';
import 'package:lab_flutter/presentation/home/controller/home_controller.dart';
import 'package:lab_flutter/presentation/home/page/home_page.dart';
import 'package:lab_flutter/presentation/poke_info/controller/poke_info_controller.dart';
import 'package:lab_flutter/presentation/poke_info/view/poke_info_page.dart';
import 'package:lab_flutter/presentation/splash/view/splash_page.dart';
import 'package:lab_flutter/routes/app_routes.dart';
import 'package:lab_flutter/services/pokemon_services.dart';

class AppPages {
  static const initialPage = AppRoutes.splash;
  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashPage()),
    GetPage(
      name: AppRoutes.login,
      page: LoginPage.new,
      binding: BindingsBuilder.put(() => LoginController()),
    ),
    GetPage(
      name: AppRoutes.home,
      page: HomePage.new,
      binding: BindingsBuilder.put(
        () => HomeController(pokemonService: Get.find<PokemonServices>()),
      ),
    ),
    GetPage(
      name: '${AppRoutes.pokemonDetail}/:id',
      page: PokeInfoPage.new,
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 180),
      binding: BindingsBuilder.put(
        () => PokeInfoController(apiServices: Get.find<PokemonServices>()),
      ),
    ),
  ];
}
