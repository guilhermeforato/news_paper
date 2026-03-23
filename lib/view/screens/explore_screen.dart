import 'package:flutter/material.dart';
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

  final ScrollController _scrollController = ScrollController();

  List<Article> _articles = [];
  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasMore = true; // Indica se ainda tem mais notícias para carregar

  int _page = 1;
  final int _pageSize = 10;
  final double _topRightPadding = 20;
  final double _separatorHeight = 18;

  @override
  void initState() {
    super.initState();
    _loadInitialArticles();
    _scrollController.addListener(_onScroll);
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
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildContent(BuildContext context) {
    final Article featured = _articles.first;
    final List<Article> others =
      _articles.length > 1 ? _articles.sublist(1) : <Article>[];
    final int totalItems = 1 + others.length + (_isLoadingMore ? 1 : 0);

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
          child: ListView.separated(
            controller: _scrollController,
            padding: EdgeInsets.all(_separatorHeight).copyWith(top: 0),
            itemCount: totalItems,
            separatorBuilder: (_, index) =>
              SizedBox(height: index == 0 ? _separatorHeight : 14),
            itemBuilder: (context, index) {
              if (index == 0) {
                return FeaturedArticleCard(
                  article: featured,
                  onTap: () {
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (_) => ArticleScreen(article: featured),
                      ),
                    );
                  },
                );
              }

              final newsIndex = index - 1;

              if (newsIndex < others.length) {
                final article = others[newsIndex];
                return ArticleCard(
                  article: article,
                  onTap: () {
                    Navigator.push(context,
                      MaterialPageRoute(
                        builder: (_) => ArticleScreen(article: article),
                      ),
                    );
                  },
                );
              }
              return const ArticleCardShimmer();
            },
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
        _page = 1;
        _hasMore = articles.length == _pageSize;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    // Ponto máximo de rolagem (final da lista)
    final maxScroll = _scrollController.position.maxScrollExtent;

    final currentScroll = _scrollController.position.pixels;

    if (currentScroll >= maxScroll - 300) {
      _loadMoreArticles();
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

  Future<void> _loadMoreArticles() async {
    if (_isLoadingMore || !_hasMore || _isLoading) return;

    setState(() {
      _isLoadingMore = true;
    });

    try {
      final nextPage = _page + 1;

      final newArticles = await _newsService.getTopHeadlines(
        page: nextPage,
        pageSize: _pageSize,
      );

      setState(() {
        _articles.addAll(newArticles);
        _page = nextPage;
        _hasMore = newArticles.length == _pageSize;
        _isLoadingMore = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingMore = false;
      });
    }
  }
}
