import 'package:flutter/material.dart';

class AppColors {
  // ── Primary Brand ──────────────────────────────────────────
  static const Color primary = Color(0xFFFF4500);
  static const Color primaryLight = Color(0xFFFF6B35);
  static const Color primaryDark = Color(0xFFCC3700);
  static const Color primaryGlow = Color(0x44FF4500);

  // ── Backgrounds ────────────────────────────────────────────
  static const Color background = Color(0xFF080808);
  static const Color surface = Color(0xFF111111);
  static const Color card = Color(0xFF1C1C1C);
  static const Color cardElevated = Color(0xFF252525);
  static const Color cardHigh = Color(0xFF2E2E2E);

  // ── Glassmorphism ──────────────────────────────────────────
  static const Color glassLight = Color(0x18FFFFFF);
  static const Color glassBorder = Color(0x22FFFFFF);
  static const Color glassDark = Color(0x14000000);
  static const Color glassOverlay = Color(0x0AFFFFFF);

  // ── Text ───────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFF8F8F8);
  static const Color textSecondary = Color(0xFF8A8A8A);
  static const Color textHint = Color(0xFF4A4A4A);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF3A3A3A);

  // ── Status ─────────────────────────────────────────────────
  static const Color success = Color(0xFF22C55E);
  static const Color successGlow = Color(0x3322C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningGlow = Color(0x33F59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color errorGlow = Color(0x33EF4444);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoGlow = Color(0x333B82F6);

  // ── Borders / Dividers ──────────────────────────────────────
  static const Color divider = Color(0xFF1E1E1E);
  static const Color border = Color(0xFF2A2A2A);
  static const Color borderLight = Color(0xFF333333);

  // ── Gradients ──────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFF4500), Color(0xFFFF6B35)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryGradientV = LinearGradient(
    colors: [Color(0xFFFF4500), Color(0xFFCC2200)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [Color(0xFF0D0D0D), Color(0xFF080808)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient warmDarkGradient = LinearGradient(
    colors: [Color(0xFF1A0A00), Color(0xFF080808)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient glassGradient = LinearGradient(
    colors: [Color(0x22FFFFFF), Color(0x06FFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const RadialGradient primaryRadial = RadialGradient(
    colors: [Color(0xFFFF6B35), Color(0xFFFF4500), Color(0xFF8B1A00)],
    stops: [0.0, 0.5, 1.0],
  );
}
