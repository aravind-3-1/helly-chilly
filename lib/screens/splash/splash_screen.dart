import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseCtrl;
  late AnimationController _rotateCtrl;
  late AnimationController _particleCtrl;

  @override
  void initState() {
    super.initState();

    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _rotateCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    _particleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();

    Future.delayed(const Duration(milliseconds: 3600), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const OnboardingScreen(),
            transitionsBuilder: (_, anim, __, child) =>
                FadeTransition(opacity: anim, child: child),
            transitionDuration: const Duration(milliseconds: 700),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _rotateCtrl.dispose();
    _particleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ── Radial background ────────────────────────────────
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _pulseCtrl,
              builder: (_, __) => Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, -0.2),
                    radius: 0.7 + 0.1 * _pulseCtrl.value,
                    colors: [
                      const Color(0xFF2A0A00),
                      AppColors.background,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── Orbiting ring ────────────────────────────────────
          Center(
            child: AnimatedBuilder(
              animation: _rotateCtrl,
              builder: (_, __) => Transform.rotate(
                angle: _rotateCtrl.value * 2 * math.pi,
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.08),
                      width: 1,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 0,
                        left: 115,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary.withOpacity(0.5),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.4),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── Second ring (counter-rotating) ──────────────────
          Center(
            child: AnimatedBuilder(
              animation: _rotateCtrl,
              builder: (_, __) => Transform.rotate(
                angle: -_rotateCtrl.value * 2 * math.pi * 0.6,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primaryLight.withOpacity(0.06),
                      width: 1,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── Floating food particles ──────────────────────────
          ..._buildParticles(size),

          // ── Main content ──────────────────────────────────────
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo orb
                AnimatedBuilder(
                  animation: _pulseCtrl,
                  builder: (_, child) => Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const RadialGradient(
                        colors: [
                          Color(0xFFFF6B35),
                          Color(0xFFFF4500),
                          Color(0xFF8B1A00),
                        ],
                        stops: [0.0, 0.5, 1.0],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(
                              0.3 + 0.25 * _pulseCtrl.value),
                          blurRadius: 50 + 20 * _pulseCtrl.value,
                          spreadRadius: 4 + 4 * _pulseCtrl.value,
                        ),
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.15),
                          blurRadius: 80,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: child,
                  ),
                  child: const Center(
                    child: Text('🌯', style: TextStyle(fontSize: 52)),
                  ),
                )
                    .animate()
                    .scale(
                        duration: 900.ms,
                        curve: Curves.elasticOut,
                        begin: const Offset(0.2, 0.2))
                    .fade(duration: 500.ms),

                const SizedBox(height: 36),

                // Brand name
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [
                      Color(0xFFFFFFFF),
                      Color(0xFFE0E0E0),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ).createShader(bounds),
                  child: const Text(
                    'Helly & Chilly',
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -1.0,
                      height: 1.0,
                    ),
                  ),
                )
                    .animate(delay: 400.ms)
                    .slideY(begin: 0.4, duration: 700.ms, curve: Curves.easeOut)
                    .fade(duration: 600.ms),

                const SizedBox(height: 10),

                // Gradient tagline
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryLight],
                  ).createShader(bounds),
                  child: const Text(
                    'TASTE THE DIFFERENCE',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white,
                      letterSpacing: 4.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
                    .animate(delay: 650.ms)
                    .fade(duration: 600.ms)
                    .slideY(begin: 0.3),

                const SizedBox(height: 8),

                Text(
                  'Mahabubnagar\'s #1 Cafe',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.3),
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w400,
                  ),
                ).animate(delay: 800.ms).fade(duration: 600.ms),

                const SizedBox(height: 72),

                // Dot loading animation
                _DotLoader()
                    .animate(delay: 1100.ms)
                    .fade(duration: 500.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildParticles(Size size) {
    final emojis = ['🍔', '☕', '🍕', '🥤', '🍹', '🥪'];
    final positions = [
      const Offset(0.08, 0.12),
      const Offset(0.88, 0.18),
      const Offset(0.05, 0.72),
      const Offset(0.90, 0.68),
      const Offset(0.15, 0.88),
      const Offset(0.80, 0.85),
    ];

    return List.generate(emojis.length, (i) {
      return Positioned(
        left: positions[i].dx * size.width,
        top: positions[i].dy * size.height,
        child: Text(
          emojis[i],
          style: TextStyle(fontSize: 20 + (i % 3) * 6.0),
        )
            .animate(
              delay: Duration(milliseconds: 600 + i * 150),
              onPlay: (ctrl) => ctrl.repeat(reverse: true),
            )
            .fade(
              begin: 0.0,
              end: 0.25,
              duration: const Duration(milliseconds: 1800),
            )
            .scale(
              begin: const Offset(0.7, 0.7),
              end: const Offset(1.1, 1.1),
              duration: const Duration(milliseconds: 1800),
              curve: Curves.easeInOut,
            ),
      );
    });
  }
}

class _DotLoader extends StatefulWidget {
  @override
  State<_DotLoader> createState() => _DotLoaderState();
}

class _DotLoaderState extends State<_DotLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (i) {
            final delay = i / 3;
            final t = (_ctrl.value - delay).clamp(0.0, 1.0);
            final scale = 0.5 + 0.5 * math.sin(t * math.pi);
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              child: Transform.scale(
                scale: scale,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withOpacity(0.4 + 0.6 * scale),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3 * scale),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
