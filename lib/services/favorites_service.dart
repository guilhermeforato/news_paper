import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/article.dart';

class FavoritesService {
  static const _key = 'favorite_articles';

  Future<List<Article>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    try {
      final raw = prefs.getString(_key);

      if (raw == null || raw.isEmpty) {
        return [];
      }

      final List<dynamic> decoded = jsonDecode(raw);
      return decoded
          .map((item) => Article.fromStoredJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // Se houver dados antigos no formato StringList, limpa a chave.
      await prefs.remove(_key);
      return [];
    }
  }

  Future<bool> isFavorite(String url) async {
    final favorites = await getFavorites();
    return favorites.any((article) => article.url == url);
  }

  Future<void> toggleFavorite(Article article) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    final exists = favorites.any((item) => item.url == article.url);

    List<Article> updated;

    if (exists) {
      updated = favorites.where((item) => item.url != article.url).toList();
    } else {
      updated = [...favorites, article];
    }

    final encoded = jsonEncode(
      updated.map((article) => article.toJson()).toList(),
    );

    await prefs.setString(_key, encoded);
  }

  Future<void> removeFavorite(String url) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    // Remove o artigo com a URL correspondente da lista de favoritos.
    final updated = favorites.where((article) => article.url != url).toList();

    final encoded = jsonEncode(
      updated.map((article) => article.toJson()).toList(),
    );

    await prefs.setString(_key, encoded);
  }
}