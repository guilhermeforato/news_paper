import 'package:flutter/material.dart';

class FeaturedArticleCardShell extends StatelessWidget {
  final Widget image;
  final List<Widget> children;

  const FeaturedArticleCardShell({
    super.key,
    required this.image,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: image,
        ),
        ...children,
      ],
    );
  }
}
