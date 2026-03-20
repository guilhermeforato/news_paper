import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsService {
  static const String _newsApiKey = String.fromEnvironment('NEWS_API_KEY');
  static const String _baseUrl = 'https://newsapi.org/v2';

  Future<List<Article>> getTopHeadlines({
    int page = 1,
    int pageSize = 10,
  }) async {
    debugPrint(String.fromEnvironment('NEWS_API_KEY'));
    final uri = Uri.parse(
      '$_baseUrl/top-headlines?country=us&page='
      '$page&pageSize=$pageSize&apiKey=$_newsApiKey',
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Erro ao buscar notícias: ${response.statusCode}');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);

    // Garante que seja uma lista mesmo que a chave 'articles' seja nula
    final List articles = data['articles'] ?? [];

    return articles.map((json) => Article.fromJson(json)).toList();
  }

  Future<List<Article>> searchNews(String query) async {
    final uri = Uri.parse(
      '$_baseUrl/everything?q=$query&sortBy=publishedAt&apiKey=$_newsApiKey',
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Erro ao pesquisar notícias: ${response.statusCode}');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final List articles = data['articles'] ?? [];

    return articles.map((json) => Article.fromJson(json)).toList();
  }
}