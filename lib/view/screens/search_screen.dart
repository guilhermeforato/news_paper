import 'package:flutter/material.dart';
import '../../models/article.dart';
import '../../services/news_service.dart';
import '../../util/cores.dart';
import '../widgets/article_card/article_card.dart';
import '../widgets/article_card/article_card_shimmer.dart';
import 'article_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  final NewsService _newsService = NewsService();

  List<Article> _results = [];
  bool _loading = false;
  String _query = '';

  Future<void> _search() async {
    final query = _controller.text.trim();

    if (query.isEmpty) return;

    setState(() {
      _loading = true;
      _query = query;
    });

    try {
      final results = await _newsService.searchNews(query);

      setState(() {
        _results = results;
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Cores.screenBackground,
      appBar: AppBar(title: const Text('Pesquisar')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                hintText: 'Digite um tema...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: _search,
                  icon: const Icon(Icons.arrow_forward),
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsetsGeometry.only(top: 16),
                child: _loading
                    ? ListView.separated(
                        itemCount: 4,
                        separatorBuilder: (_, _) => const SizedBox(height: 14),
                        itemBuilder: (_, _) => const ArticleCardShimmer(),
                      )
                    : _results.isEmpty
                    ? Center(
                        child: Text(
                          _query.isEmpty
                              ? 'Pesquise por notícias' // mudar deixar mais bonito
                              : 'Nenhum resultado encontrado',
                        ),
                      )
                    : ListView.separated(
                        itemCount: _results.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 14),
                        itemBuilder: (context, index) {
                          final article = _results[index];

                          return ArticleCard(
                            article: article,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ArticleScreen(article: article),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
