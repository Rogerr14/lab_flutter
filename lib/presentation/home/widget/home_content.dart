import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/presentation/home/controller/home_controller.dart';
import 'package:lab_flutter/presentation/home/widget/empty_search_widget.dart';
import 'package:lab_flutter/presentation/home/widget/favorites_content.dart';
import 'package:lab_flutter/presentation/home/widget/pokemon_card_widget.dart';
import 'package:lab_flutter/shared/widget/text_widget.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class HomeContent extends StatelessWidget {
  final HomeController controller;

  const HomeContent({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isSearchLoading.value &&
          controller.searchQuery.value.isNotEmpty &&
          controller.searchResultPokemon.isEmpty) {
        return const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(
              child: CircularProgressIndicator(
                color: AppTheme.electricYellow,
              ),
            ),
          ),
        );
      }

      if (controller.isSearchEmpty.value ||
          controller.pokemonAvaliable.isEmpty) {
        return const SliverToBoxAdapter(child: EmptySearchWidget());
      }

      return SliverList(
        delegate: SliverChildListDelegate([
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppTheme.nightBlue, AppTheme.shell],
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed:
                        controller.canGoPrevious && !controller.isPageLoading.value
                        ? controller.goToPreviousPage
                        : null,
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: AppTheme.electricYellow,
                      size: 18,
                    ),
                  ),
                ),
                controller.isPageLoading.value
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: AppTheme.electricYellow,
                        ),
                      )
                    : TextWidget(text: '${controller.currentPage}/${controller.totalPages}', textColor: AppTheme.mist, fontWeight: FontWeight.w600,),
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppTheme.nightBlue, AppTheme.shell],
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed:
                        controller.canGoNext && !controller.isPageLoading.value
                        ? controller.goToNextPage
                        : null,
                    icon: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: AppTheme.electricYellow,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10,),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.pokemonAvaliable.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.74,
            ),
            itemBuilder: (context, index) {
              final pokemon = controller.pokemonAvaliable[index];
              return PokemonCardWidget(
                pokemon: pokemon,
                onFavorite: () => controller.favoritesController
                    .addFavoritePokemon(id: pokemon.id),
                onTap: () => controller.openPokemonDetail(pokemon.id),
              );
            },
          ),
          const SizedBox(height: 18),
          // _PaginationPanel(controller: controller),
        ]),
      );
    });
  }
}
