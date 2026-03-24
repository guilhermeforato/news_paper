import 'package:flutter/material.dart';
import 'package:newspaper/models/article.dart';
import '../view/screens/article_screen.dart';

class PageNavigation {
  PageNavigation(BuildContext context){
    _context = context;
  }

  late final BuildContext _context;

  void pushPage(Widget newPage) {
    Navigator.push(_context, _pageBuilder(newPage));
  }

  void pushArticlePage(Article article) => pushPage(
    ArticleScreen(article: article)
  );

  MaterialPageRoute _pageBuilder(Widget widget) => MaterialPageRoute(
    builder: (BuildContext context) => widget
  );
}