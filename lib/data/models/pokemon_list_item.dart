
import 'package:lab_flutter/data/models/pokemon_detail.dart';

class PokemonListItem {
  const PokemonListItem({
    required this.name,
    required this.url,
    required this.id,
  });

  final String name;
  final String url;
  final int id;

  String get imageUrl =>
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';

  String get formattedName =>
      name.isEmpty ? name : '${name[0].toUpperCase()}${name.substring(1)}';

  String get formattedId => '#${id.toString().padLeft(3, '0')}';
  String get shortUrl => '/pokemon/$id';

  factory PokemonListItem.fromJson(Map<String, dynamic> json) {
    final url = json['url'] as String? ?? '';
    return PokemonListItem(
      name: json['name'] as String? ?? '',
      url: url,
      id: _extractId(url),
    );
  }

  factory PokemonListItem.fromDetail(PokemonDetail detail) {
    return PokemonListItem(
      name: detail.name,
      url: detail.apiPath,
      id: detail.id,
    );
  }

  static int _extractId(String url) {
    final segments = Uri.parse(url).pathSegments.where((e) => e.isNotEmpty);
    final idSegment = segments.isEmpty ? '' : segments.last;
    return int.tryParse(idSegment) ?? 0;
  }
}
