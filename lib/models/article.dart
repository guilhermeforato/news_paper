class Article {
  final String title;
  final String description;
  final String content;
  final String author;
  final String imageUrl;
  final String sourceName;
  final DateTime? publishedAt;
  final String url;

  const Article({
    required this.title,
    required this.description,
    required this.content,
    required this.author,
    required this.imageUrl,
    required this.sourceName,
    required this.publishedAt,
    required this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) => _fromJson(
    json: json,
    sourceName: json['source'] != null ? json['source']['name'] : null,
    imageUrl: json['urlToImage'] ?? '',
  );

  factory Article.fromStoredJson(Map<String, dynamic> json) => _fromJson(
    json: json,
    sourceName: json['sourceName'],
    imageUrl: json['imageUrl'],
  );

  static Article _fromJson({
    required Map<String, dynamic> json,
    required String? sourceName,
    required String? imageUrl
  }) => Article(
    title: json['title'] ?? 'Sem título',
    description: json['description'] ?? 'Sem descrição disponível.',
    content: json['content'] ?? '',
    author: json['author'] ?? '',
    imageUrl: imageUrl ?? '',
    sourceName: sourceName ?? 'Fonte desconhecida',
    publishedAt: json['publishedAt'] != null ?
      DateTime.tryParse(json['publishedAt']) : null,
    url: json['url'],
  );

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'content': content,
      'author': author,
      'imageUrl': imageUrl,
      'sourceName': sourceName,
      'publishedAt': publishedAt?.toIso8601String(),
      'url': url,
    };
  }
}