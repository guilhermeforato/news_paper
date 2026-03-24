import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../models/article.dart';
import '../../services/news_service.dart';
import '../../util/cores.dart';
import '../widgets/article_card/article_card.dart';
import '../widgets/featured_article/featured_article_card.dart';
import 'article_screen.dart';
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

  List<Article> _articles = [];
  bool _isLoading = true;

  final int _pageSize = 10;
  final double _topRightPadding = 20;
  final double _separatorHeight = 18;

  @override
  void initState() {
    super.initState();
    _loadInitialArticles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Cores.screenBackground,
      body: SafeArea(
        child: _isLoading ? _buildLoadingState()
          : _articles.isEmpty
          ? const Center(child: Text('Nenhuma notícia encontrada'))
          : _buildContent(context),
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
                child: Text(
                  'Notícias',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SearchScreen()),
                ),
                icon: const Icon(Icons.search_rounded),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(_separatorHeight).copyWith(top: 0),
            child: PagingListener(
              controller: _pagingController,
              builder: (context, state, fetchNextPage) =>
                PagedListView<int, Article>(
                  state: state,
                  fetchNextPage: fetchNextPage,
                  builderDelegate: PagedChildBuilderDelegate(
                    itemBuilder: (context, item, index) {
                      if (index == 0) {
                        return FeaturedArticleCard(
                          topPadding: _separatorHeight,
                          article: item,
                          onTap: () => Navigator.push(context, MaterialPageRoute(
                            builder: (_) => ArticleScreen(article: item),
                          )),
                        );
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: ArticleCard(
                          article: item,
                          onTap: () => Navigator.push(context, MaterialPageRoute(
                            builder: (_) => ArticleScreen(article: item),
                          )),
                        ),
                      );
                    }
                  ),
                ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _loadInitialArticles() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final List<Article> articles = await _newsService.getTopHeadlines(
        page: 1,
        pageSize: _pageSize,
      );
      setState(() {
        _articles = articles;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildLoadingState() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
      itemCount: 5,
      separatorBuilder: (_, index) =>
          SizedBox(height: index == 0 ? 18 : 14),
      itemBuilder: (context, index) {
        if (index == 0) {
          return const FeaturedArticleCardShimmer();
        }
        return const ArticleCardShimmer();
      },
    );
  }
}