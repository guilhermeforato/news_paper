import 'package:flutter/material.dart';

class Cores {
  Cores._();

  // Brand
  static const Color primary = Color(0xFF2D6BFF);

  // Backgrounds
  static const Color screenBackground = Color(0xFFF4F5F8);
  static const Color imagePlaceholder = Color(0xFFE9ECF3);
  static const Color articleImagePlaceholder = Color(0xFFF1F2F6);

  // Shimmer
  static const Color shimmerBase = Color(0xFFE8EBF2);
  static const Color shimmerHighlight = Color(0xFFF6F8FC);

  // Overlays / shadows
  static final Color boxShadow = Colors.black.withValues(alpha: 0.06);

  // Text
  static final Color textMuted = Colors.black.withValues(alpha: 0.45);
  static final Color textSource = Colors.black.withValues(alpha: 0.50);
  static final Color textSecondary = Colors.black.withValues(alpha: 0.55);
  static final Color textDescription = Colors.black.withValues(alpha: 0.58);
}
