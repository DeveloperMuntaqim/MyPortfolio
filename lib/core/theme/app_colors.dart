import 'package:flutter/material.dart';

class AppColors {
  // Ultra Dark Backgrounds (Void Theme)
  static const Color background = Color(0xFF020205); // Deepest Void
  static const Color surface = Color(0xFF0F0F16); // Slightly lighter for cards
  static const Color surfaceLight =
      Color(0xFF1C1C26); // Hover state / Secondary cards

  // Neon Accents (Cyberpunk Inspired)
  static const Color primary = Color(0xFF00F0FF); // Cyan Neon
  static const Color secondary = Color(0xFF7000FF); // Deep Purple Neon
  static const Color accent = Color(0xFFFF0055); // Hot Pink

  // Functional Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textMuted = Color(0xFF4B5563);
  static const Color border = Color(0xFF27273A);

  // Status
  static const Color success = Color(0xFF00FF94);
  static const Color warning = Color(0xFFFFB800);
  static const Color error = Color(0xFFFF003C);
  static const Color green = success; // For syntax highlighting usages
  static const Color purple = secondary;
  static const Color orange = Color(0xFFFF9100);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF00F0FF), Color(0xFF0055FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFF7000FF), Color(0xFFA200FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF00F0FF), Color(0xFF7000FF), Color(0xFFFF0055)],
    stops: [0.0, 0.5, 1.0],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glassGradient = LinearGradient(
    colors: [
      Color(0x15FFFFFF),
      Color(0x05FFFFFF),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
