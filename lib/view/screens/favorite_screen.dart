import 'package:flutter/material.dart';
import '../../models/article.dart';
import '../../services/favorites_service.dart';
import '../../util/cores.dart';
import '../widgets/article_card/article_card.dart';
import 'article_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => FavoritesScreenState();
}

class FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesService _favoritesService = FavoritesService();

  List<Article> _favorites = []; // Lista de notícias favoritas carregadas
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    // Carrega os favoritos quando a tela é inicializada
    _loadFavorites();
  }

  // Recarrega os favoritos sempre que a tela ganhar foco novamente
  // (por exemplo, após voltar de uma tela de detalhes)
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favoriteGet = await _favoritesService.getFavorites();

    if (!mounted) return;

    setState(() {
      _favorites = favoriteGet;
      _isLoading = false;
    });
  }

  // Reatualiza a tela de favoritos, útil para ser chamada após adicionar ou
  // remover um favorito em outras telas
  Future<void> refreshFavorites() async {
    await _loadFavorites();
  }

  Future<void> _removeFavorite(Article article) async {
    if (article.url.isEmpty) return;

    await _favoritesService.removeFavorite(article.url);

    final updated = await _favoritesService.getFavorites();

    if (!mounted) return;

    setState(() {
      _favorites = updated;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Cores.screenBackground,
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _favorites.isEmpty
            ? _buildEmptyState()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Favoritos',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            '${_favorites.length} ${_favorites.length == 1 ?
                            'item salvo' : 'itens salvos'}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Cores.textSource,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsetsGeometry.only(top: 14),
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
                        itemCount: _favorites.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 14),
                        itemBuilder: (context, index) {
                          final article = _favorites[index];
                          return Stack(
                            children: [
                              ArticleCard(
                                article: article,
                                onTap: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          ArticleScreen(article: article),
                                    ),
                                  );
                                  _loadFavorites();
                                },
                              ),
                              Positioned(
                                top: 10,
                                right: 10,
                                child: Material(
                                  color: Cores.textMuted,
                                  shape: const CircleBorder(),
                                  child: InkWell(
                                    customBorder: const CircleBorder(),
                                    onTap: () => _removeFavorite(article),
                                    child: const Padding(
                                      padding: EdgeInsets.all(8),
                                      child: Icon(
                                        Icons.close_rounded,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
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

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                    color: Cores.boxShadow,
                  ),
                ],
              ),
              child: const Icon(
                Icons.bookmark_border_rounded,
                size: 36,
                color: Cores.primary,
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.only(top: 18),
              child: const Text(
                'Nenhum favorito ainda',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.only(top: 8),
              child: Text(
                'Salve notícias para encontrá-las aqui depois.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: Cores.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
