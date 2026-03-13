import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/article.dart';

class FeaturedArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback? onTap;

  const FeaturedArticleCard({super.key, required this.article, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: AspectRatio(
              aspectRatio: 16 / 10,
              child: article.imageUrl == null || article.imageUrl!.isEmpty
                  ? Container(
                      color: const Color(0xFFE9ECF3),
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 34,
                        ),
                      ),
                    )
                  : CachedNetworkImage(
                      imageUrl: article.imageUrl!,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: const Color(0xFFE9ECF3),
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: const Color(0xFFE9ECF3),
                        child: const Center(
                          child: Icon(Icons.broken_image_outlined, size: 34),
                        ),
                      ),
                    ),
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.only(top: 12),
            child: Text(
              article.title,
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
            padding: EdgeInsetsGeometry.only(top: 8),
            child: Text(
              article.sourceName ?? 'Fonte desconhecida',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: Colors.black.withValues(alpha: 0.50),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
