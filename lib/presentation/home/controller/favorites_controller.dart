import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:lab_flutter/data/models/pokemon_detail.dart';
import 'package:lab_flutter/data/repository/favorites_repository.dart';
import 'package:lab_flutter/services/modal_service.dart';
import 'package:lab_flutter/services/pokemon_services.dart';

class FavoritesController extends GetxController {
  FavoritesController({required FavoritesRepository repository, required PokemonServices  pokemonService})
    : _repository = repository,
      _pokemonServices = pokemonService;


  final FavoritesRepository _repository;
  final PokemonServices _pokemonServices;

  final favoriteIds = <int>[].obs;
  final favoritePokemon = <PokemonDetail>[].obs;
  final isLoading = false.obs;
  final hasError = false.obs;

  bool isFavorite(int id) => favoriteIds.contains(id);

  final Map<int, PokemonDetail> _detailCache = <int, PokemonDetail>{}.obs;
  PokemonDetail? detailFor(int id) => _detailCache[id];

  Future<void> init() async {
    favoriteIds.assignAll(await _repository.loadFavorites());
    await loadFavoritesPokemon();
  }


  Future<void> addFavoritePokemon({required int id, PokemonDetail? detail})async{
    if(isFavorite(id)){
      favoriteIds.remove(id);
      favoritePokemon.removeWhere((pokemon)=> pokemon.id == id);
    }else{
      favoriteIds.add(id);
      if(detail != null){
        _detailCache[id] = detail;
        favoritePokemon.add(detail);
      } 
    }


    favoriteIds.sort();
    await _repository.saveFavorites(favoriteIds);
    if(detail == null  && isFavorite(id)){
      loadFavoritesPokemon();
    }
  }

  Future<void> loadFavoritesPokemon()async{
    if(favoriteIds.isEmpty){
      favoritePokemon.clear();
      hasError.value = false;
      return;
    }

    isLoading.value = true;
    hasError.value = false;


    try{
      final values = <PokemonDetail>[];
      for(final id in favoriteIds){
        final cached = _detailCache[id];
        if(cached != null){
          values.add(cached);
          continue;
        }
        final detail = await _pokemonServices.getPokemonDetail('$id');
        _detailCache[id] = detail!;
        values.add(detail);
      }
      favoritePokemon.assignAll(values);
    }on Exception {
       hasError.value = true;
       ModalService.showError(title: 'Favoritos no disponibles', message: 'ocurrió un error');
    }finally{
      isLoading.value = false;
    }
  }

   void cachePokemon(PokemonDetail detail) {
    _detailCache[detail.id] = detail;
  }


   Future<void> preloadPokemonDetails(Iterable<int> ids) async {
    for (final id in ids) {
      if (_detailCache.containsKey(id)) {
        continue;
      }

      try {
        final detail = await _pokemonServices.getPokemonDetail('$id');
        if(detail != null){

        _detailCache[id] = detail;
        }  
      } on Exception {
        // Avoid interrupting the page if one card detail cannot be prefetched.
      }
    }
    favoritePokemon.refresh();
  }
}
