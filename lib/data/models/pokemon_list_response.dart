
import 'package:lab_flutter/data/models/pokemon_list_item.dart';

class PokemonListResponse {
  const PokemonListResponse({required this.count, required this.results});

  final int count;
  final List<PokemonListItem> results;
}