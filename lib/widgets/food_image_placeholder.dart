import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

/// Rich gradient food image placeholder with shimmer highlight and noise texture
class FoodImagePlaceholder extends StatelessWidget {
  final String categoryId;
  final String name;
  final double height;
  final double width;
  final String? heroTag;

  const FoodImagePlaceholder({
    super.key,
    required this.categoryId,
    required this.name,
    this.height = 130,
    this.width = double.infinity,
    this.heroTag,
  });

  static const Map<String, Map<String, dynamic>> _styles = {
    'shawarma': {
      'emoji': '🌯',
      'gradient': [Color(0xFF6B0F00), Color(0xFFD4380D), Color(0xFFFF6B35)],
      'accent': Color(0xFFFF4500),
    },
    'burgers': {
      'emoji': '🍔',
      'gradient': [Color(0xFF3D1800), Color(0xFFB45309), Color(0xFFF59E0B)],
      'accent': Color(0xFFF59E0B),
    },
    'pizza': {
      'emoji': '🍕',
      'gradient': [Color(0xFF5C0000), Color(0xFFB91C1C), Color(0xFFEF4444)],
      'accent': Color(0xFFEF4444),
    },
    'sandwiches': {
      'emoji': '🥪',
      'gradient': [Color(0xFF3B1900), Color(0xFFC2440C), Color(0xFFFF7A30)],
      'accent': Color(0xFFFF8C00),
    },
    'coffee': {
      'emoji': '☕',
      'gradient': [Color(0xFF1A0D00), Color(0xFF78350F), Color(0xFFA16207)],
      'accent': Color(0xFFD97706),
    },
    'shakes': {
      'emoji': '🥤',
      'gradient': [Color(0xFF2D0060), Color(0xFF7C3AED), Color(0xFFA855F7)],
      'accent': Color(0xFF9333EA),
    },
    'mocktails': {
      'emoji': '🍹',
      'gradient': [Color(0xFF003040), Color(0xFF0E7490), Color(0xFF06B6D4)],
      'accent': Color(0xFF0891B2),
    },
  };

  @override
  Widget build(BuildContext context) {
    final style = _styles[categoryId] ?? {
      'emoji': '🍽️',
      'gradient': [const Color(0xFF1A1A1A), const Color(0xFF2E2E2E), const Color(0xFF3A3A3A)],
      'accent': AppColors.primary,
    };

    final colors = (style['gradient'] as List).cast<Color>();
    final accent = style['accent'] as Color;

    final imageWidget = Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // ── Decorative rings ──────────────────────────────
          Positioned(
            top: -height * 0.25,
            right: -width * 0.15,
            child: Container(
              width: height * 0.9,
              height: height * 0.9,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.05),
                  width: 20,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -height * 0.2,
            left: -height * 0.1,
            child: Container(
              width: height * 0.6,
              height: height * 0.6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withOpacity(0.15),
              ),
            ),
          ),

          // ── Shimmer highlight ─────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: height * 0.35,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.08),
                    Colors.transparent,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // ── Accent glow ───────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: height * 0.5,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    accent.withOpacity(0.12),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // ── Emoji ────────────────────────────────────────
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  style['emoji'] as String,
                  style: TextStyle(fontSize: height * 0.38),
                ),
                if (height > 120) ...[
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Text(
                      name,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.3,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );

    if (heroTag != null) {
      return Hero(
        tag: heroTag!,
        child: imageWidget,
      );
    }
    return imageWidget;
  }
}
