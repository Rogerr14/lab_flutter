import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/presentation/home/controller/home_controller.dart';
import 'package:lab_flutter/presentation/home/widget/favorites_content.dart';
import 'package:lab_flutter/presentation/home/widget/floating_button_menu.dart';
import 'package:lab_flutter/presentation/home/widget/home_content.dart';
import 'package:lab_flutter/presentation/home/widget/skeleton_loading.dart';
import 'package:lab_flutter/presentation/splash/widget/lens_widget.dart';
import 'package:lab_flutter/shared/widget/text_form_field_widget.dart';
import 'package:lab_flutter/shared/widget/text_widget.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.midnight,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30),
        child: Obx(() {
          if (controller.isInitialLoading.value) {
            return const SkeletonLoading();
          }
          return Stack(
            children: [
              RefreshIndicator(
                onRefresh: controller.refreshPage,
                child: CustomScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
                        child: Container(
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [AppTheme.nightBlue, AppTheme.shell],
                            ),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x22000000),
                                blurRadius: 22,
                                offset: Offset(0, 14),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Lens(size: 54, color: AppTheme.skyBlue),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const TextWidget(
                                          text: 'Pokedex',
                                          fontWeight: FontWeight.bold,
                                          textColor: AppTheme.electricYellow,
                                          sizeText: 20,
                                        ),
                                        const TextWidget(text: 'Toda la información de tus pokemons a la mano', 
                                        textColor: AppTheme.mist, sizeText: 15,)
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              Obx(
                                () => TextFormFieldWidget(
                                  controller: controller.searchController,
                                  onChanged: controller.onSearch,
                                  hintText: 'Buscar por nombre ej: Ditto',
                                  prefixIcon: Icons.search,
                                  suffixIcon:
                                      controller.searchQuery.value.isNotEmpty
                                      ? IconButton(
                                          onPressed: controller.clearSearch,
                                          icon: const Icon(Icons.close_rounded),
                                        )
                                      : null,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsetsGeometry.fromLTRB(
                        20,
                        0,
                        20,
                        120,
                      ),
                      sliver: controller.selectedTab.value == 0 ?
                      HomeContent(controller:  controller,)
                      : FavoritesContent(
                        searchQuery: controller.searchQuery.value,
                          favoritesController: controller.favoritesController,
                          onTapPokemon: controller.openPokemonDetail,
                        )
                    ),
                  ],
                ),
              ),
              const FloatingButtonMenu(),
            ],
          );
        }),
      ),
    );
  }
}
