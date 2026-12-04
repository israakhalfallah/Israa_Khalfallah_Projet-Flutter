import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Arrière-plans
  static const Color background = Color(0xFF0B0B12);
  static const Color surface = Color(0xFF161626);
  static const Color surfaceVariant = Color(0xFF1E1F38);
  static const Color surfaceLight = Color(0xFF28294B);

  // Couleurs principales CinéTrack
  static const Color primary = Color(0xFF6C5CE7);
  static const Color primaryLight = Color(0xFF8C7CFF);
  static const Color primaryDark = Color(0xFF5141C4);
  static const Color secondary = Color(0xFF8E44AD);
  static const Color accent = Color(0xFF00CEC9);

  // Évaluation & Statuts
  static const Color rating = Color(0xFFFFB800);
  static const Color success = Color(0xFF00B894);
  static const Color error = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFA801);

  // Textes & Éléments neutres
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA0A0B2);
  static const Color textMuted = Color(0xFF6C6C82);
  static const Color divider = Color(0xFF25263F);
  static const Color cardBorder = Color(0xFF2C2D4A);

  // Dégradés
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardOverlayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      Color(0xCC0B0B12),
      Color(0xFF0B0B12),
    ],
    stops: [0.3, 0.75, 1.0],
  );
}
