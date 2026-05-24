import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/data/models/pokemon_list_item.dart';
import 'package:lab_flutter/presentation/home/controller/favorites_controller.dart';
import 'package:lab_flutter/shared/widget/text_widget.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class PokemonCardWidget extends StatelessWidget {
  final PokemonListItem pokemon;
  final Function() onFavorite;
  final Function() onTap;
  final List<String>? types;

  const PokemonCardWidget({
    super.key,
    required this.pokemon,
    required this.onFavorite,
    required this.onTap,
    this.types,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: Ink(
          decoration: BoxDecoration(
            color: AppTheme.shell,
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                color: Color(0x18000000),
                blurRadius: 18,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Row(
                  children: [
                    TextWidget(
                      text: pokemon.formattedId,
                      textColor: Colors.white60,
                      fontWeight: FontWeight.w800,
                    ),
                    const Spacer(),
                    GetX<FavoritesController>(
                      builder: (controller) => IconButton(
                        onPressed: onFavorite,
                        icon: Icon(
                          controller.isFavorite(pokemon.id)
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: AppTheme.electricYellow,
                        ),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Center(
                    child: CachedNetworkImage(
                      imageUrl: pokemon.imageUrl,
                      fit: BoxFit.contain,
                      placeholder: (context, url) => const SizedBox(
                        width: 28,
                        height: 28,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.4,
                          color: AppTheme.electricYellow,
                        ),
                      ),
                      errorWidget: (context, url, error) => const Icon(
                        Icons.catching_pokemon_rounded,
                        size: 54,
                        color: AppTheme.electricYellow,
                      ),
                    ),
                  ),
                ),
                Text(
                  pokemon.formattedName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                if (types != null)
                  _PokemonTypes(types: types!)
                else
                  GetX<FavoritesController>(
                    builder: (controller) => _PokemonTypes(
                      types: controller.detailFor(pokemon.id)?.types ?? const <String>[],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PokemonTypes extends StatelessWidget {
  const _PokemonTypes({required this.types});

  final List<String> types;

  @override
  Widget build(BuildContext context) {
    if (types.isEmpty) {
      return Text(
        'Cargando tipos...',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: Colors.white60),
      );
    }

    return SizedBox(
      height: 30,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: types.length,
        separatorBuilder: (context, index) => const SizedBox(width: 6),
        itemBuilder: (context, index) => _TypeBadge(label: types[index]),
      ),
    );
  }
}



class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppTheme.electricYellow.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppTheme.electricYellow.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: AppTheme.electricYellow,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
