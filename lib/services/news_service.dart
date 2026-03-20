import 'dart:convert';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsService {
  static const String _newsApiKey = String.fromEnvironment('NEWS_API_KEY');
  static const String _baseUrl = 'https://newsapi.org/v2';

  Future<List<Article>> _fetchArticles(Uri uri) async {
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      debugPrint('Erro ao buscar artigos: ${response.statusCode}');
      return [];
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final List articles = data['articles'] ?? [];

    return articles.map((json) => Article.fromJson(json)).toList();
  }

  Future<List<Article>> getTopHeadlines({
    int page = 1,
    int pageSize = 10,
  }) async {
    final uri = Uri.parse(
      '$_baseUrl/top-headlines?country=us&page=$page&pageSize=$pageSize&apiKey=$_newsApiKey',
    );
    return _fetchArticles(uri);
  }

  Future<List<Article>> searchNews(String query) async {
    final uri = Uri.parse(
      '$_baseUrl/everything?q=$query&sortBy=publishedAt&apiKey=$_newsApiKey',
    );
    return _fetchArticles(uri);
  }
}