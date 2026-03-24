import 'package:flutter/material.dart';
import '../../shadows/bottom_box_shadow.dart';

class ArticleCardShell extends StatelessWidget {
  final Widget child;
  const ArticleCardShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BottomBoxShadow()
        ],
      ),
      child: child,
    );
  }
}
