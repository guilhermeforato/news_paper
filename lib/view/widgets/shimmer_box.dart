import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../util/cores.dart';

class ShimmerBox extends StatelessWidget {
  final double height;
  final double? width;

  const ShimmerBox({
    super.key,
    required this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Cores.shimmerBase,
      highlightColor: Cores.shimmerHighlight,
      child: Container(
        width: width,
        height: height,
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}