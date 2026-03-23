import 'package:flutter/material.dart';
import 'package:newspaper/widgets/shimmer_box.dart';
import 'article_card_content.dart';
import 'article_card_shell.dart';

class ArticleCardShimmer extends StatelessWidget {
  const ArticleCardShimmer({super.key});

  static const double _featuredArticleSize = 100;

  @override
  Widget build(BuildContext context) {
    return ArticleCardShell(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: const ShimmerBox(
              width: _featuredArticleSize,
              height: _featuredArticleSize,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ArticleCardContent(
              children: const [
                _ShimmerLine16(),
                SizedBox(height: 8),
                _ShimmerLine16(width: 180),
                SizedBox(height: 10),
                _ShimmerLine12(),
                SizedBox(height: 6),
                _ShimmerLine12(width: 140),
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

class _ShimmerLine16 extends StatelessWidget {
  final double? width;
  const _ShimmerLine16({this.width});

  @override
  Widget build(BuildContext context) => ShimmerBox(height: 16, width: width);
}

class _ShimmerLine12 extends StatelessWidget {
  final double? width;
  const _ShimmerLine12({this.width});

  @override
  Widget build(BuildContext context) => ShimmerBox(height: 12, width: width);
}
