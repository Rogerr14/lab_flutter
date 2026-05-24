import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/data/models/pokemon_list_item.dart';
import 'package:lab_flutter/presentation/home/controller/favorites_controller.dart';
import 'package:lab_flutter/presentation/home/widget/empty_search_widget.dart';
import 'package:lab_flutter/presentation/home/widget/pokemon_card_widget.dart';
import 'package:lab_flutter/presentation/home/widget/skeleton_loading.dart';
import 'package:lab_flutter/shared/widget/text_widget.dart';
import 'package:lab_flutter/theme/app_theme.dart';


class FavoritesContent extends StatelessWidget {
  final FavoritesController favoritesController;
  final ValueChanged<int> onTapPokemon;
  final String searchQuery;

  const FavoritesContent({
    super.key,
    required this.favoritesController,
    required this.onTapPokemon,
    required this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    return Obx((){
      final normalizedQuery = searchQuery.trim().toLowerCase();
      final filteredPokemon = normalizedQuery.isEmpty
          ? favoritesController.favoritePokemon
          : favoritesController.favoritePokemon
                .where(
                  (pokemon) => pokemon.name.toLowerCase().contains(normalizedQuery),
                )
                .toList();

       if (favoritesController.isLoading.value) {
        return const SliverToBoxAdapter(child: SkeletonLoading());
      }

      if (favoritesController.favoritePokemon.isEmpty) {
        return const SliverToBoxAdapter(child: EmptyFavWidget());
      }

      if (filteredPokemon.isEmpty) {
        return const SliverToBoxAdapter(child: EmptySearchWidget());
      }

      return SliverGrid(
        delegate: SliverChildBuilderDelegate((context, index) {
          final pokemon = filteredPokemon[index];
          return PokemonCardWidget(
            pokemon: PokemonListItem.fromDetail(pokemon),
            types: pokemon.types,
            onFavorite: () => favoritesController.addFavoritePokemon(id: pokemon.id),
            onTap: () => onTapPokemon(pokemon.id),
          );
        }, childCount: filteredPokemon.length),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.74,
        ),
      );
    });
    
  }
}


class EmptyFavWidget extends StatelessWidget {
  const EmptyFavWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.shell,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.favorite_border_rounded,
            size: 48,
            color: AppTheme.electricYellow,
          ),
          const SizedBox(height: 12),
          TextWidget(text: 'Todavia no tienes Pokemons Favoritos guardados.', fontWeight: FontWeight.w600, textColor: Colors.white70,)
        ],
      ), 
    );
  }
}
