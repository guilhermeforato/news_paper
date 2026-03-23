import 'package:flutter/material.dart';
import '../../../util/cores.dart';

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
          BoxShadow(
            blurRadius: 18,
            offset: const Offset(0, 10),
            color: Cores.boxShadow,
          ),
        ],
      ),
      child: child,
    );
  }
}
