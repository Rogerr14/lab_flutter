

import 'package:get/get.dart';
import 'package:lab_flutter/data/models/pokemon_detail.dart';
import 'package:lab_flutter/presentation/home/controller/favorites_controller.dart';
import 'package:lab_flutter/services/modal_service.dart';
import 'package:lab_flutter/services/pokemon_services.dart';

class PokeInfoController extends GetxController{
  PokeInfoController({required PokemonServices apiServices})
  : _apiService = apiServices;

  final PokemonServices _apiService;
  final FavoritesController favoritesController = Get.find<FavoritesController>();


  final pokemon = Rxn<PokemonDetail>();
  final isLoading = true.obs;
  final hasError = false.obs;

  String get pokemonId => Get.parameters['id'] ?? '';


  @override
  void onInit() {
    
    super.onInit();
    getPokemonDetail();
  }

  bool get isFavorite {
    final value = pokemon.value;
    return value != null && favoritesController.isFavorite(value.id);
  }



  Future<void> getPokemonDetail()async{
    isLoading.value = true;
    hasError.value = false;

    try{
      final response = await _apiService.getPokemonDetail(pokemonId);
      if(response ==  null){
        isLoading.value = false;
        ModalService.showInfo(title: 'Información no encontrada', message: 'Este pokemon aun no ha sido estudiado',);
        return;
      }
      pokemon.value = response;
      favoritesController.cachePokemon(response);
    }on Exception{
      hasError.value = true;
      ModalService.showError(title: 'Detalle no disponible', message: 'La pokedex no pudo encontrar información');
    }
    finally{
      isLoading.value = false;
    }
  }



  Future<void> addFavorite()async{
    final value = pokemon.value;
    if(value == null) return;
    await favoritesController.addFavoritePokemon(id: value.id, detail: value);
  }
}