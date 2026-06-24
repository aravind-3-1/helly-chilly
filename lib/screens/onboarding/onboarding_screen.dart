import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../auth/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageCtrl = PageController();
  int _currentPage = 0;

  final List<_OnboardingData> _pages = const [
    _OnboardingData(
      emoji: '🌯',
      gradient: [Color(0xFF3D0900), Color(0xFF8B1A00), Color(0xFF1A0500)],
      accentColor: Color(0xFFFF4500),
      title: 'Fresh Every\nTime',
      subtitle:
          'We craft each order with love using the freshest ingredients sourced daily.',
      tag: 'QUALITY FIRST',
    ),
    _OnboardingData(
      emoji: '🛵',
      gradient: [Color(0xFF001A3D), Color(0xFF003780), Color(0xFF000D1A)],
      accentColor: Color(0xFF3B82F6),
      title: 'Lightning\nFast Delivery',
      subtitle:
          'From our kitchen to your doorstep in under 30 minutes — guaranteed.',
      tag: 'SPEED MATTERS',
    ),
    _OnboardingData(
      emoji: '🏆',
      gradient: [Color(0xFF1A1000), Color(0xFF3D2800), Color(0xFF0D0800)],
      accentColor: Color(0xFFF59E0B),
      title: 'Mahabubnagar\'s\n#1 Cafe',
      subtitle:
          'Loved by thousands. Premium flavours. Unbeatable prices. Order now.',
      tag: 'AWARD WINNING',
    ),
  ];

  void _next() {
    if (_currentPage < _pages.length - 1) {
      _pageCtrl.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      _navigateToLogin();
    }
  }

  void _navigateToLogin() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const LoginScreen(),
        transitionsBuilder: (_, anim, __, child) => FadeTransition(
          opacity: anim,
          child: SlideTransition(
            position: Tween<Offset>(
                    begin: const Offset(0, 0.05), end: Offset.zero)
                .animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
            child: child,
          ),
        ),
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[_currentPage];
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Animated background gradient
          AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: page.gradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // PageView
          PageView.builder(
            controller: _pageCtrl,
            itemCount: _pages.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, index) =>
                _OnboardingPage(data: _pages[index]),
          ),

          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 0, 28, 32),
                child: Column(
                  children: [
                    // Dot indicators
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _pages.length,
                        (i) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: i == _currentPage ? 28 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: i == _currentPage
                                ? page.accentColor
                                : Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Action row
                    Row(
                      children: [
                        // Skip
                        if (_currentPage < _pages.length - 1)
                          GestureDetector(
                            onTap: _navigateToLogin,
                            child: Text(
                              'Skip',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.4),
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )
                        else
                          const SizedBox(width: 40),

                        const Spacer(),

                        // Next / Get Started
                        GestureDetector(
                          onTap: _next,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            height: 58,
                            width: _currentPage == _pages.length - 1
                                ? 200
                                : 64,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  page.accentColor,
                                  page.accentColor.withOpacity(0.7),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(32),
                              boxShadow: [
                                BoxShadow(
                                  color: page.accentColor.withOpacity(0.4),
                                  blurRadius: 24,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Center(
                              child: _currentPage == _pages.length - 1
                                  ? const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Get Started',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.3,
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Icon(
                                          Icons.arrow_forward_rounded,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ],
                                    )
                                  : const Icon(
                                      Icons.arrow_forward_rounded,
                                      color: Colors.white,
                                      size: 26,
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingData {
  final String emoji;
  final List<Color> gradient;
  final Color accentColor;
  final String title;
  final String subtitle;
  final String tag;

  const _OnboardingData({
    required this.emoji,
    required this.gradient,
    required this.accentColor,
    required this.title,
    required this.subtitle,
    required this.tag,
  });
}

class _OnboardingPage extends StatelessWidget {
  final _OnboardingData data;

  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(28, 48, 28, 160),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tag
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: data.accentColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: data.accentColor.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Text(
                data.tag,
                style: TextStyle(
                  color: data.accentColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.5,
                ),
              ),
            ).animate().fade(duration: 500.ms).slideX(begin: -0.2),

            const Spacer(),

            // Hero emoji
            Center(
              child: Text(
                data.emoji,
                style: const TextStyle(fontSize: 120),
              )
                  .animate()
                  .scale(
                    begin: const Offset(0.4, 0.4),
                    duration: 800.ms,
                    curve: Curves.elasticOut,
                  )
                  .fade(duration: 400.ms),
            ),

            const Spacer(),

            // Title
            Text(
              data.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 44,
                fontWeight: FontWeight.w800,
                letterSpacing: -1.5,
                height: 1.05,
              ),
            )
                .animate(delay: 100.ms)
                .slideY(begin: 0.3, duration: 600.ms, curve: Curves.easeOut)
                .fade(duration: 500.ms),

            const SizedBox(height: 16),

            // Subtitle
            Text(
              data.subtitle,
              style: TextStyle(
                color: Colors.white.withOpacity(0.55),
                fontSize: 16,
                height: 1.65,
                fontWeight: FontWeight.w400,
              ),
            )
                .animate(delay: 200.ms)
                .slideY(begin: 0.3, duration: 600.ms, curve: Curves.easeOut)
                .fade(duration: 500.ms),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
