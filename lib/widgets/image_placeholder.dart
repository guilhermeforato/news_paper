import 'package:flutter/material.dart';

class ImagePlaceholder extends StatelessWidget {
  final Widget child;

  const ImagePlaceholder({
    super.key,
    this.child = const Icon(Icons.broken_image_outlined, size: 34),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFE9ECF3),
      child: Center(child: child),
    );
  }
}
