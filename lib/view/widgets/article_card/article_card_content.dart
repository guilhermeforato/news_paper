import 'package:flutter/material.dart';

class ArticleCardContent extends StatelessWidget {
  final List<Widget> children;
  final double spacing;

  const ArticleCardContent({
    super.key,
    required this.children,
    this.spacing = 0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: spacing,
        children: children,
      ),
    );
  }
}
