import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:newspaper/view/widgets/image_placeholder.dart';
import '../../models/article.dart';
import '../../services/favorites_service.dart';
import '../../util/cores.dart';

class ArticleScreen extends StatefulWidget {
  final Article article;

  const ArticleScreen({super.key, required this.article});

  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}

class _ArticleScreenState extends State<ArticleScreen> {
  final FavoritesService _favoritesService = FavoritesService();
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    if (widget.article.url.isEmpty) return;

    final result = await _favoritesService.isFavorite(widget.article.url);

    setState(() {
      _isFavorite = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Cores.screenBackground,
      body: SafeArea(
        child: Column(
          children: [
            if (widget.article.imageUrl.isNotEmpty)
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(26),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: widget.article.imageUrl,
                      width: double.infinity,
                      height: 260,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) =>
                        const ImagePlaceholder(),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Cores.textMuted,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: Icon(
                          _isFavorite ? Icons.bookmark : Icons.bookmark_border,
                          color: Colors.white,
                        ),
                        onPressed: () async {
                          if (widget.article.url.isEmpty) return;

                          await _favoritesService.toggleFavorite(
                            widget.article,
                          );

                          setState(() {
                            _isFavorite = !_isFavorite;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.article.title,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        height: 1.15,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.only(top: 12),
                      child: Text(
                        [
                          widget.article.sourceName,
                          if (widget.article.author.isNotEmpty)
                            widget.article.author,
                        ].join(' • '),
                        style: TextStyle(
                          color: Cores.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.only(top: 18),
                      child: Text(
                        widget.article.content.isEmpty ?
                          widget.article.description : widget.article.content,
                        style: const TextStyle(fontSize: 16, height: 1.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
