
import 'package:flutter/material.dart';

/// Shared color & gradient tokens for the "Movies Hub" dark cinematic theme.
/// Put this file at: lib/core/theme/app_colors.dart
class AppColors {
  AppColors._();

  // Base surfaces
  static const Color background = Color(0xFF0A0C10);
  static const Color surface = Color(0xFF16191F);
  static const Color surfaceLight = Color(0xFF1E222A);

  // Text
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFA0A5AD);
  static const Color textMuted = Color(0xFF6C7078);

  // Accent
  static const Color amber = Color(0xFFFFC53D);
  static const Color pink = Color(0xFFFF5D8F);
  static const Color purple = Color(0xFF9B5DE5);
  static const Color cyan = Color(0xFF4FD1E8);

  /// Background of the whole app: deep teal fading into near-black.
  static const LinearGradient screenBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF10262A), Color(0xFF0A0C10), Color(0xFF0A0C10)],
    stops: [0.0, 0.45, 1.0],
  );

  /// The pink -> purple -> cyan accent used for FAB rings / play buttons.
  static const SweepGradient accentRing = SweepGradient(
    colors: [pink, purple, cyan, pink],
  );

  static const LinearGradient accentLinear = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [pink, purple, cyan],
  );

  static BoxShadow cardShadow = BoxShadow(
    color: Colors.black.withOpacity(0.35),
    blurRadius: 16,
    offset: const Offset(0, 8),
  );
}