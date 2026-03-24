import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../util/cores.dart';

class ArticleImage extends StatelessWidget {
  final String imageUrl;
  const ArticleImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        width: 100,
        height: 100,
        child: imageUrl.isEmpty ? Container(
          color: Cores.articleImagePlaceholder,
          child: const Icon(Icons.image_not_supported_outlined),
        )
            : CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(
            color: Cores.articleImagePlaceholder,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2)
            ),
          ),
          errorWidget: (context, url, error) => Container(
            color: Cores.articleImagePlaceholder,
            child: const Icon(Icons.broken_image_outlined),
          ),
        ),
      ),
    );
  }
}
