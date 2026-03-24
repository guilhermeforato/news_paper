import 'package:flutter/material.dart';
import '../../../models/article.dart';
import '../../../util/cores.dart';
import 'article_card_content.dart';
import 'article_card_shell.dart';
import 'article_image.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const ArticleCard({
    super.key,
    required this.article,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ArticleCardShell(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            ArticleImage(imageUrl: article.imageUrl),
            Expanded(
              child: ArticleCardContent(
                spacing: 6,
                children: [
                    Text(article.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                    Expanded(
                      child: Text(article.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.3,
                          color: Cores.textDescription,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(article.sourceName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: Cores.textMuted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}