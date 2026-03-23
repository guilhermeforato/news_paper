import 'package:flutter/material.dart';
import '../../util/cores.dart';

class ImagePlaceholder extends StatelessWidget {
  final Widget child;

  const ImagePlaceholder({
    super.key,
    this.child = const Icon(Icons.broken_image_outlined, size: 34),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Cores.imagePlaceholder,
      child: Center(child: child),
    );
  }
}
