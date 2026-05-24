class PokemonDetail {
  const PokemonDetail({
    required this.id,
    required this.name,
    required this.spriteUrl,
    required this.height,
    required this.weight,
    required this.types,
    required this.abilities,
    required this.stats,
  });

  final int id;
  final String name;
  final String spriteUrl;
  final int height;
  final int weight;
  final List<String> types;
  final List<String> abilities;
  final List<PokemonStat> stats;

  String get formattedName =>
      name.isEmpty ? name : '${name[0].toUpperCase()}${name.substring(1)}';

  String get formattedId => '#${id.toString().padLeft(3, '0')}';
  String get apiPath => '/pokemon/$id';
  String get formattedHeight => '${(height / 10).toStringAsFixed(1)} m';
  String get formattedWeight => '${(weight / 10).toStringAsFixed(1)} kg';

  factory PokemonDetail.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as int? ?? 0;
    final sprite =
        ((json['sprites'] as Map<String, dynamic>? ?? const {})['front_default']
            as String?) ??
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';

    final types = (json['types'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(
          (type) => (type['type'] as Map<String, dynamic>? ?? const {})['name'],
        )
        .whereType<String>()
        .toList();

    final abilities = (json['abilities'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(
          (ability) =>
              (ability['ability'] as Map<String, dynamic>? ?? const {})['name'],
        )
        .whereType<String>()
        .toList();

    final stats = (json['stats'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(PokemonStat.fromJson)
        .toList();

    return PokemonDetail(
      id: id,
      name: json['name'] as String? ?? '',
      spriteUrl: sprite,
      height: json['height'] as int? ?? 0,
      weight: json['weight'] as int? ?? 0,
      types: types,
      abilities: abilities,
      stats: stats,
    );
  }
}


class PokemonStat {
  const PokemonStat({required this.name, required this.baseStat});

  final String name;
  final int baseStat;

  String get formattedName => switch (name) {
    'special-attack' => 'Sp. Atk',
    'special-defense' => 'Sp. Def',
    _ =>
      name
          .split('-')
          .map(
            (segment) => '${segment[0].toUpperCase()}${segment.substring(1)}',
          )
          .join(' '),
  };

  factory PokemonStat.fromJson(Map<String, dynamic> json) {
    final stat = json['stat'] as Map<String, dynamic>? ?? const {};
    return PokemonStat(
      name: stat['name'] as String? ?? '',
      baseStat: json['base_stat'] as int? ?? 0,
    );
  }
}