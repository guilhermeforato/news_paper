class Article {
  final String title;
  final String? description;
  final String? content;
  final String? author;
  final String? imageUrl;
  final String? sourceName;
  final DateTime? publishedAt;
  final String? url;

  const Article({
    required this.title,
    this.description,
    this.content,
    this.author,
    this.imageUrl,
    this.sourceName,
    this.publishedAt,
    this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'Sem título',
      description: json['description'],
      content: json['content'],
      author: json['author'],
      imageUrl: json['urlToImage'],
      sourceName: json['source'] != null ? json['source']['name'] : null,
      publishedAt: json['publishedAt'] != null
          ? DateTime.tryParse(json['publishedAt'])
          : null,
      url: json['url'],
    );
  }

  factory Article.fromStoredJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'Sem título',
      description: json['description'],
      content: json['content'],
      author: json['author'],
      imageUrl: json['imageUrl'],
      sourceName: json['sourceName'],
      publishedAt: json['publishedAt'] != null
          ? DateTime.tryParse(json['publishedAt'])
          : null,
      url: json['url'],
    );
  }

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