import 'package:flutter/material.dart';
import 'package:newspaper/widgets/shimmer_box.dart';
import 'article_card_content.dart';
import 'article_card_shell.dart';

class ArticleCardShimmer extends StatelessWidget {
  const ArticleCardShimmer({super.key});

  final double _featuredArticleSize = 100;

  @override
  Widget build(BuildContext context) {
    return ArticleCardShell(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: ShimmerBox(
              width: _featuredArticleSize,
              height: _featuredArticleSize,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ArticleCardContent(
              children: const [
                  ShimmerBox(height: 16),
                  SizedBox(height: 8),
                  ShimmerBox(height: 16, width: 180),
                  SizedBox(height: 10),
                  ShimmerBox(height: 12),
                  SizedBox(height: 6),
                  ShimmerBox(height: 12, width: 140),
                  Spacer(),
                  ShimmerBox(height: 10, width: 90),
                ],
              ),
          ),
        ],
      ),
    );
  }
}
