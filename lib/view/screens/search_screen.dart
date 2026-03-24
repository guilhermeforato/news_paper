import 'dart:async';

import 'package:flutter/material.dart';
import '../../models/article.dart';
import '../../services/news_service.dart';
import '../../util/cores.dart';
import '../../util/page_navigation.dart';
import '../widgets/article_card/article_card.dart';
import '../widgets/article_card/article_card_shimmer.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _valueController = TextEditingController();
  final NewsService _newsService = NewsService();
  final SizedBox _separator = const SizedBox(height: 14);
  final StreamController<String> _queryController = StreamController<String>();
  late final Stream<List<Article>> _resultsStream;

  @override
  void initState() {
    super.initState();
    _resultsStream = Stream<List<Article>>.multi(
      (MultiStreamController<List<Article>> controller) async {
        final List<Article> initial =
          await _newsService.getTopHeadlines(page: 1, pageSize: 10);
        controller.add(initial);

        await for (final String query in _queryController.stream) {
          final List<Article> results = await _newsService.searchNews(query);
          controller.add(results);
        }
        controller.close();
      },
    );
  }

  void _search() {
    final String query = _valueController.text.trim();
    if (query.isEmpty) return;
    _queryController.add(query);
  }

  @override
  void dispose() {
    _valueController.dispose();
    _queryController.close();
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
              controller: _valueController,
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
                padding: const EdgeInsets.only(top: 16),
                child: StreamBuilder<List<Article>>(
                  stream: _resultsStream,
                  builder: (BuildContext context,
                    AsyncSnapshot<List<Article>> snapshot,
                  ) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return ListView.separated(
                        itemCount: 4,
                        separatorBuilder: (_, _) => _separator,
                        itemBuilder: (_, _) => const ArticleCardShimmer(),
                      );
                    }
                    if (!snapshot.hasData) {
                      return const Center(child: Text('Pesquise por notícias'));
                    }
                    if (snapshot.data!.isEmpty) {
                      return const Center(
                        child: Text('Nenhum resultado encontrado'),
                      );
                    }
                    return ListView.separated(
                      itemCount: snapshot.data!.length,
                      separatorBuilder: (_, _) => _separator,
                      itemBuilder: (BuildContext context, int index) {
                        final Article article = snapshot.data![index];
                        return ArticleCard(
                          article: article,
                          onTap: () => PageNavigation(context)
                            .pushArticlePage(article),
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
