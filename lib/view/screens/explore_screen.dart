import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../models/article.dart';
import '../../services/news_service.dart';
import '../../util/cores.dart';
import '../../util/page_navigation.dart';
import '../widgets/article_card/article_card.dart';
import '../widgets/featured_article/featured_article_card.dart';
import 'search_screen.dart';
import '../widgets/article_card/article_card_shimmer.dart';
import '../widgets/featured_article/featured_article_card_shimmer.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final NewsService _newsService = NewsService();
  late final _pagingController = PagingController<int, Article>(
    getNextPageKey: (state) =>
      state.lastPageIsEmpty ? null : state.nextIntPageKey,
    fetchPage: (pageKey) => _newsService.getTopHeadlines(
      page: pageKey,
      pageSize: _pageSize,
    ),
  );

  final int _pageSize = 10;
  final double _topRightPadding = 20;
  final double _separatorHeight = 18;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Cores.screenBackground,
      body: SafeArea(
        child: FutureBuilder<List<Article>>(
          future: _loadInitialArticles(),
          builder: (context, asyncSnapshot) =>
            switch(asyncSnapshot.connectionState) {
              ConnectionState.waiting || ConnectionState.active =>
                _buildLoadingState(),
              ConnectionState.none => const Center(
                child: Text('Nenhuma notícia encontrada')
              ),
              ConnectionState.done => _buildContent(context),
            }
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Evita memory leaks ao remover o listener do controlador de rolagem
    _pagingController.dispose();
    super.dispose();
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            18, _topRightPadding, _topRightPadding, 0
          ),
          child: Row(
            children: [
              const Expanded(
                child: Text('Notícias',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
                ),
              ),
              IconButton(
                onPressed: () => PageNavigation(context).pushPage(
                  const SearchScreen(),
                ),
                icon: const Icon(Icons.search_rounded),
              ),
            ],
          ),
        ),
        Expanded(
          child: PagingListener(
            controller: _pagingController,
            builder: (context, state, fetchNextPage) =>
              PagedListView<int, Article>(
                state: state,
                padding: EdgeInsets.all(_separatorHeight).copyWith(top: 0),
                fetchNextPage: fetchNextPage,
                builderDelegate: PagedChildBuilderDelegate(
                  itemBuilder: (context, item, index) {
                    if (index == 0) {
                      return FeaturedArticleCard(
                        topPadding: _separatorHeight,
                        article: item,
                        onTap: () => _pushArticlePage(item),
                      );
                    }
                    return Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: ArticleCard(
                        article: item,
                        onTap: () => _pushArticlePage(item),
                      ),
                    );
                  }
                ),
              ),
          ),
        ),
      ],
    );
  }

  void _pushArticlePage(Article article) {
    PageNavigation(context).pushArticlePage(article);
  }

  Future<List<Article>> _loadInitialArticles() async {
    try {
      return await _newsService.getTopHeadlines(
        page: 1,
        pageSize: _pageSize,
      );
    } catch (e) {
      debugPrint('Erro ao carregar notícias: $e');
      return [];
    }
  }

  Widget _buildLoadingState() => ListView.separated(
    padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
    itemCount: 5,
    separatorBuilder: (_, index) => SizedBox(height: index == 0 ? 18 : 14),
    itemBuilder: (context, index) => index == 0 ?
      const FeaturedArticleCardShimmer() : const ArticleCardShimmer(),
  );
}