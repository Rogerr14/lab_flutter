import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/data/models/pokemon_detail.dart';
import 'package:lab_flutter/presentation/poke_info/controller/poke_info_controller.dart';
import 'package:lab_flutter/presentation/poke_info/widget/error_widget.dart';
import 'package:lab_flutter/shared/widget/text_widget.dart';
import 'package:lab_flutter/theme/app_theme.dart';

class PokeInfoPage extends GetView<PokeInfoController> {
  const PokeInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.midnight,
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(color: AppTheme.electricYellow),
            );
          }

          if (controller.hasError.value || controller.pokemon.value == null) {
            return ErrorAlertWidget(controller: controller);
          }
          final pokemon = controller.pokemon.value!;
          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsetsGeometry.fromLTRB(20, 16, 20, 14),
                  child: Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.nightBlue, AppTheme.shell],
                      ),
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: Get.back,
                              icon: const Icon(
                                Icons.arrow_back_rounded,
                                color: Colors.white,
                              ),
                            ),
                            const Spacer(),
                            Obx(
                              () => IconButton(
                                onPressed: controller.addFavorite,
                                icon: Icon(
                                  controller.isFavorite
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  color: AppTheme.electricYellow,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        TextWidget(text: pokemon.formattedId),
                        TextWidget(
                          text: pokemon.formattedName,
                          fontWeight: FontWeight.bold,
                          sizeText: 30,
                        ),
                        const SizedBox(height: 18),
                        Center(
                          child: CachedNetworkImage(
                            imageUrl: pokemon.spriteUrl,
                            width: 190,
                            height: 190,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 18),

                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            ...pokemon.types.map(_DetailTag.new),
                            ...pokemon.abilities.map(
                              (a) => _DetailTag(a, isAccent: false),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _DataPanel(
                      title: 'Medidas',
                      child: Row(
                        children: [
                          Expanded(
                            child: _MetricCard(
                              label: 'Altura',
                              value: pokemon.formattedHeight,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _MetricCard(
                              label: 'Peso',
                              value: pokemon.formattedWeight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    _DataPanel(
                      title: 'Habilidades',
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: pokemon.abilities
                            .map(
                              (ability) => _DetailTag(ability, isAccent: false),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _DataPanel(
                      title: 'Base Stats',
                      child: Column(
                        children: pokemon.stats
                            .map((stat) => _StatBar(stat: stat))
                            .toList(),
                      ),
                    ),
                  ]),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _DetailTag extends StatelessWidget {
  const _DetailTag(this.label, {this.isAccent = true});

  final String label;
  final bool isAccent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isAccent
            ? AppTheme.electricYellow.withValues(alpha: 0.16)
            : Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: isAccent
              ? AppTheme.electricYellow.withValues(alpha: 0.35)
              : Colors.white12,
        ),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: isAccent ? AppTheme.electricYellow : Colors.white70,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _DataPanel extends StatelessWidget {
  const _DataPanel({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.nightBlue,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Colors.white54),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _StatBar extends StatelessWidget {
  const _StatBar({required this.stat});

  final PokemonStat stat;

  @override
  Widget build(BuildContext context) {
    final normalized = (stat.baseStat.clamp(0, 160)) / 160;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  stat.formattedName,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                ),
              ),
              Text(
                '${stat.baseStat}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.electricYellow,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              minHeight: 10,
              value: normalized.toDouble(),
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppTheme.electricYellow,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
