import 'dart:convert';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsService {
  static const String _newsApiKey = String.fromEnvironment('NEWS_API_KEY');
  static const String _baseUrl = 'https://newsapi.org/v2';

  Future<List<Article>> _fetchArticles(Uri uri) async {
    final authenticatedUri = uri.replace(
      queryParameters: {...uri.queryParameters, 'apiKey': _newsApiKey},
    );
    final response = await http.get(authenticatedUri);

    if (response.statusCode != 200) {
      debugPrint('Erro ao buscar artigos: ${response.statusCode}');
      return [];
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final List articles = data['articles'] ?? [];

    print('Artigos recebidos: ${articles.length}');

    return articles.map((json) => Article.fromJson(json)).toList();
  }

  Future<List<Article>> getTopHeadlines({
    int page = 1,
    int pageSize = 10,
  }) async {
    final uri = Uri.parse('$_baseUrl/top-headlines').replace(queryParameters: {
      'country': 'us',
      'page': '$page',
      'pageSize': '$pageSize',
    });
    return _fetchArticles(uri);
  }

  Future<List<Article>> searchNews(String query) async {
    final uri = Uri.parse('$_baseUrl/everything').replace(queryParameters: {
      'q': query,
      'sortBy': 'publishedAt'
    });
    return _fetchArticles(uri);
  }
}