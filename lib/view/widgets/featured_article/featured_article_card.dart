import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../models/article.dart';
import '../../../util/cores.dart';
import '../image_placeholder.dart';
import 'featured_article_card_shell.dart';

class FeaturedArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;
  final double topPadding;

  const FeaturedArticleCard({
    super.key,
    required this.article,
    required this.onTap,
    required this.topPadding,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(top: topPadding),
        child: FeaturedArticleCardShell(
          image: AspectRatio(
            aspectRatio: 16 / 10,
            child: article.imageUrl.isEmpty ? const ImagePlaceholder()
                : CachedNetworkImage(
              imageUrl: article.imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => const ImagePlaceholder(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              errorWidget: (context, url, error) => const ImagePlaceholder(),
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(article.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 18,
                  height: 1.2,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(article.sourceName,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: Cores.textSource,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
