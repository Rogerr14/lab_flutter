import 'package:shared_preferences/shared_preferences.dart';

class FavoritesRepository {
  static const _favoritesKey = 'favorite_pokemon_ids';

  Future<List<int>> loadFavorites() async {
    final preferences = await SharedPreferences.getInstance();
    final values = preferences.getStringList(_favoritesKey) ?? <String>[];
    return values.map(int.tryParse).whereType<int>().toList()..sort();
  }

  Future<void> saveFavorites(List<int> favoriteIds) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setStringList(
      _favoritesKey,
      favoriteIds.map((id) => '$id').toList(),
    );
  }
}
