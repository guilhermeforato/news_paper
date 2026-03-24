import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/article.dart';

class FavoritesService {
  static const String _key = 'favorite_articles';

  Future<List<Article>> getFavorites() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      final String raw = prefs.getString(_key) ?? '';
      if (raw.isEmpty) return [];
      final List<dynamic> decoded = jsonDecode(raw);
      return decoded
        .map((item) => Article.fromStoredJson(item as Map<String, dynamic>))
        .toList()
      ;
    } catch (e) {
      // Se houver dados antigos no formato StringList, limpa a chave.
      await prefs.remove(_key);
      return [];
    }
  }

  Future<bool> isFavorite(String url) async => (
    await getFavorites()
  ).any((article) => article.url == url);

  Future<void> removeFavorite(String url) async => await _persist(
    (await getFavorites()).where((a) => a.url != url).toList()
  );

  Future<void> toggleFavorite(Article article) async {
    final List<Article> favorites = await getFavorites();

    if (favorites.any((a) => a.url == article.url)) {
      await removeFavorite(article.url);
    } else {
      await _persist([...favorites, article]);
    }
  }

  Future<void> _persist(List<Article> articles) async => await (
    await SharedPreferences.getInstance()
  ).setString(_key,
    jsonEncode(articles.map((a) => a.toJson()).toList()),
  );
}