import 'dart:async';
import 'dart:isolate';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/data/models/pokemon_list_item.dart';
import 'package:lab_flutter/presentation/home/controller/favorites_controller.dart';
import 'package:lab_flutter/routes/app_routes.dart';
import 'package:lab_flutter/services/modal_service.dart';
import 'package:lab_flutter/services/pokemon_services.dart';

class HomeController extends GetxController {
  HomeController({required PokemonServices pokemonService}):
  _services = pokemonService;
  
  final PokemonServices _services;
  final FavoritesController favoritesController = Get.find<FavoritesController>();

  final searchController = TextEditingController();
  final pokedexPage = <PokemonListItem>[].obs;
  final searchResultPokemon = <PokemonListItem>[].obs;

  final selectedTab = 0.obs;
  final isInitialLoading = true.obs;
  final isPageLoading = false.obs;
  final isSearchLoading = false.obs;
  final searchQuery = ''.obs;
  final hasError = false.obs;
  final currentPage = 0.obs;
  final isSearchEmpty = false.obs;
  String _lastSearchAttempt = '';
  final totalCount = 0.obs;

  late final Worker _searchWorker;

  static const int pageSize = 4;



  List<PokemonListItem> get pokemonAvaliable => searchQuery.trim().isEmpty ? pokedexPage : searchResultPokemon;

  int get totalPages {
    if(totalCount.value == 0){
      return 1;
    }
    return (totalCount.value / pageSize).ceil();
  }

  bool get canGoPrevious => currentPage.value > 1 && searchQuery.value.isEmpty;
  bool get canGoNext =>
      currentPage.value < totalPages && searchQuery.value.isEmpty;
   Future<void> goToNextPage() => loadListPokemon(currentPage.value + 1);
  Future<void> goToPreviousPage() => loadListPokemon(currentPage.value - 1);


  @override
  void onInit() {
    super.onInit();
     _searchWorker = debounce<String>(
      searchQuery,
      (_) => _handleSearch(),
      time: const Duration(milliseconds: 450),
    );
    loadListPokemon(1);
  }


  @override
  void onClose() {
    _searchWorker.dispose();
    searchController.dispose();
    super.onClose();
  }


Future<void> openPokemonDetail(int id) async {
    await Get.toNamed('${AppRoutes.pokemonDetail}/$id');
  }
  Future<void> loadListPokemon(int page)async{
      final normalizedPage = page <1 ? 1: page;

      final offset = (normalizedPage -1) * pageSize;


      if (pokedexPage.isEmpty) {
        isInitialLoading.value = true;
      } else {
        isPageLoading.value = true;
      }

      hasError.value = false;
      isSearchEmpty.value = false;

      try{
        final response  = await _services.getAllPokemon(limit: pageSize, offset: offset);
        if(response != null){
          pokedexPage.assignAll(response.results);
          unawaited(
            favoritesController.preloadPokemonDetails(response.results.map((pokemon)=> pokemon.id)),
          );
          totalCount.value = response.count;
          currentPage.value = normalizedPage;
        }
      }on Exception{
        hasError.value = true;
        ModalService.showError(title: 'Conexión fallida', message: 'No se pudo obtener resultados');
      }finally{
        isInitialLoading.value = false;
        isPageLoading.value = false;

      }


  }


  Future<void> _handleSearch()async{
    final query = searchQuery.value.trim().toLowerCase();
    if(query.isEmpty){
      searchResultPokemon.clear();
      isSearchEmpty.value= false;
      isSearchLoading.value = false;
      return;
    }

    if (selectedTab.value == 1) {
      isSearchLoading.value = false;
      isSearchEmpty.value = false;
      return;
    }


    isSearchLoading.value = true;
    isSearchEmpty.value = false;
    _lastSearchAttempt = query;

    try{
      final pokemonDeatil = await _services.getPokemonDetail(
        query,
        silentNotFound: true,
      );
      if(_lastSearchAttempt != query){
        return;
      }
      if(pokemonDeatil ==  null){
        searchResultPokemon.clear();
        isSearchEmpty.value = true;
        return;
      }
      favoritesController.cachePokemon(pokemonDeatil);
      searchResultPokemon.assignAll([PokemonListItem.fromDetail(pokemonDeatil)]);

    }on Exception{
      if(_lastSearchAttempt != query){
        return;
      }

      searchResultPokemon.clear();
      isSearchEmpty.value = true;
    }
    finally{
      if(_lastSearchAttempt == query){
        isSearchLoading.value = false;
      }
    }
  }


  Future<void> refreshPage() async {
    if(selectedTab.value == 1){
      await favoritesController.loadFavoritesPokemon();
      return;
    }

    if(searchQuery.value.trim().isNotEmpty){
      await _handleSearch();
      return;
    }

    await loadListPokemon(currentPage.value);
  }




  void selectTab(int index) {
    selectedTab.value = index;
    if (index == 1) {
      favoritesController.loadFavoritesPokemon();
    }
  }

  void onSearch(String value) {
    searchQuery.value = value.trim();
  }

  Future<void> clearSearch() async {
    searchController.clear();
    searchQuery.value = '';
    searchResultPokemon.clear();
    isSearchEmpty.value = false;
    isSearchLoading.value = false;
  }
}
