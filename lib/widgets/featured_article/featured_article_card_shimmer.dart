import 'package:flutter/material.dart';
import 'package:newspaper/widgets/shimmer_box.dart';
import 'featured_article_card_shell.dart';

class FeaturedArticleCardShimmer extends StatelessWidget {
  const FeaturedArticleCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturedArticleCardShell(
      image: ShimmerBox(height: 220, width: double.infinity),
      children: [
        SizedBox(height: 12),
        ShimmerBox(height: 18),
        SizedBox(height: 8),
        ShimmerBox(height: 18, width: 220),
        SizedBox(height: 8),
        ShimmerBox(height: 12, width: 110),
      ],
    );
  }
}
