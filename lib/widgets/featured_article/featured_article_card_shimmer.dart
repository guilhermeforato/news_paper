import 'package:flutter/material.dart';
import 'package:newspaper/widgets/shimmer_box.dart';
import 'featured_article_card_shell.dart';

class FeaturedArticleCardShimmer extends StatelessWidget {
  const FeaturedArticleCardShimmer({super.key});

  static const SizedBox _gap = SizedBox(height: 8);
  static const double _featuredArticleImageHeight = 220;

  @override
  Widget build(BuildContext context) {
    return FeaturedArticleCardShell(
      image: const ShimmerBox(
        height: _featuredArticleImageHeight,
        width: double.infinity
      ),
      children: [
        const SizedBox(height: 12),
        const _ShimmerLine18(),
        _gap,
        const _ShimmerLine18(width: _featuredArticleImageHeight),
        _gap,
        const ShimmerBox(height: 12, width: 110),
      ],
    );
  }
}

class _ShimmerLine18 extends StatelessWidget {
  final double? width;
  const _ShimmerLine18({this.width});

  @override
  Widget build(BuildContext context) => ShimmerBox(height: 18, width: width);
}
