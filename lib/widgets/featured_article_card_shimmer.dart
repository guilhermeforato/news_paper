import 'package:flutter/material.dart';
import 'shimmer_box.dart';

class FeaturedArticleCardShimmer extends StatelessWidget {
  const FeaturedArticleCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(22)),
          child: ShimmerBox(
            height: 220,
            width: double.infinity,
          ),
        ),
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