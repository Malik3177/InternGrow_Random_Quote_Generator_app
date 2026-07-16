import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {
  static const String key = "favorite_quotes";

  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(key) ?? [];
  }

  Future<void> saveFavorites(List<String> favorites) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(key, favorites);
  }

  Future<bool> isFavorite(String quote) async {
    final favorites = await getFavorites();

    return favorites.contains(quote);
  }

  Future<void> toggleFavorite(String quote) async {
    final favorites = await getFavorites();

    if (favorites.contains(quote)) {
      favorites.remove(quote);
    } else {
      favorites.add(quote);
    }

    await saveFavorites(favorites);
  }
}