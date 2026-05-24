import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/data/repository/favorites_repository.dart';
import 'package:lab_flutter/env/environment.dart';
import 'package:lab_flutter/presentation/home/controller/favorites_controller.dart';
import 'package:lab_flutter/routes/app_pages.dart';
import 'package:lab_flutter/services/pokemon_services.dart';
import 'package:lab_flutter/theme/app_theme.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  String env = const String.fromEnvironment('ENV', defaultValue: Environment.prod);
  Environment().initconfig(env);
  final pokemonServices = PokemonServices();
  final favoritesController = Get.put(
    FavoritesController(
      repository: FavoritesRepository(),
      pokemonService: pokemonServices
    ),
    permanent: true
  );

  await favoritesController.init();
  
  Get.put<PokemonServices>(pokemonServices, permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pokedex App',
      theme: AppTheme().theme(),
      initialRoute: AppPages.initialPage,
      getPages: AppPages.routes,
    );
  }
}

