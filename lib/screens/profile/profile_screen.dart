import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/glass_widgets.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── Header ─────────────────────────────────────────
          SliverToBoxAdapter(
            child: Stack(
              children: [
                // Gradient bg
                Container(
                  height: 230,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF220600), AppColors.background],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Text(
                              'Profile',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const Spacer(),
                            TapScale(
                              onTap: () {},
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.card,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                      color: AppColors.border, width: 0.6),
                                ),
                                child: const Icon(Icons.settings_outlined,
                                    color: AppColors.textSecondary, size: 20),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Avatar row
                        Row(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: const LinearGradient(
                                      colors: [
                                        AppColors.primary,
                                        AppColors.primaryLight
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.primary
                                            .withOpacity(0.4),
                                        blurRadius: 20,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: const Center(
                                    child: Text('👤',
                                        style: TextStyle(fontSize: 36)),
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    width: 26,
                                    height: 26,
                                    decoration: BoxDecoration(
                                      color: AppColors.cardElevated,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                          color: AppColors.background,
                                          width: 2),
                                    ),
                                    child: const Icon(Icons.edit_rounded,
                                        color: AppColors.primary, size: 14),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Helly & Chilly User',
                                    style: TextStyle(
                                      color: AppColors.textPrimary,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -0.4,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    '+91 98765 43210',
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color:
                                          AppColors.primary.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color:
                                            AppColors.primary.withOpacity(0.3),
                                      ),
                                    ),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.verified_rounded,
                                            color: AppColors.primary, size: 12),
                                        SizedBox(width: 4),
                                        Text(
                                          'Verified Account',
                                          style: TextStyle(
                                            color: AppColors.primary,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Column(
                children: [
                  // ── Stats ─────────────────────────────────
                  Row(
                    children: [
                      Expanded(
                          child: _StatCard(
                              emoji: '🛵', label: 'Orders', value: '12')),
                      const SizedBox(width: 10),
                      Expanded(
                          child: _StatCard(
                              emoji: '❤️', label: 'Saved', value: '5')),
                      const SizedBox(width: 10),
                      Expanded(
                          child: _StatCard(
                              emoji: '⭐', label: 'Points', value: '840')),
                    ],
                  ).animate().slideY(begin: 0.2).fade(),

                  const SizedBox(height: 24),

                  // ── Sections ────────────────────────────────
                  _Section(
                    title: 'MY ACCOUNT',
                    items: [
                      _Item(
                        icon: Icons.person_outline_rounded,
                        label: 'Edit Profile',
                        onTap: () {},
                      ),
                      _Item(
                        icon: Icons.location_on_outlined,
                        label: 'Saved Addresses',
                        onTap: () {},
                        badge: '2 saved',
                        badgeColor: AppColors.primary,
                      ),
                      _Item(
                        icon: Icons.receipt_long_outlined,
                        label: 'Order History',
                        onTap: () {},
                      ),
                      _Item(
                        icon: Icons.payment_rounded,
                        label: 'Payment Methods',
                        onTap: () {},
                      ),
                    ],
                  ).animate(delay: 100.ms).slideY(begin: 0.2).fade(),

                  const SizedBox(height: 16),

                  _Section(
                    title: 'OFFERS & REWARDS',
                    items: [
                      _Item(
                        icon: Icons.local_offer_outlined,
                        label: 'Coupons & Offers',
                        onTap: () {},
                        badge: '3 active',
                        badgeColor: AppColors.success,
                      ),
                      _Item(
                        icon: Icons.workspace_premium_rounded,
                        label: 'Helly Rewards',
                        onTap: () {},
                        badge: '840 pts',
                        badgeColor: const Color(0xFFF59E0B),
                      ),
                    ],
                  ).animate(delay: 150.ms).slideY(begin: 0.2).fade(),

                  const SizedBox(height: 16),

                  _Section(
                    title: 'SUPPORT',
                    items: [
                      _Item(
                        icon: Icons.help_outline_rounded,
                        label: 'Help Center',
                        onTap: () {},
                      ),
                      _Item(
                        icon: Icons.chat_bubble_outline_rounded,
                        label: 'Live Chat Support',
                        onTap: () {},
                        badge: 'Online',
                        badgeColor: AppColors.success,
                      ),
                      _Item(
                        icon: Icons.info_outline_rounded,
                        label: 'About Helly & Chilly',
                        onTap: () => _showAbout(context),
                      ),
                    ],
                  ).animate(delay: 200.ms).slideY(begin: 0.2).fade(),

                  const SizedBox(height: 16),

                  // ── Logout ─────────────────────────────────
                  TapScale(
                    onTap: () => _confirmLogout(context),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.error.withOpacity(0.18),
                          width: 0.6,
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.logout_rounded,
                              color: AppColors.error, size: 18),
                          SizedBox(width: 10),
                          Text(
                            'Sign Out',
                            style: TextStyle(
                              color: AppColors.error,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ).animate(delay: 250.ms).slideY(begin: 0.2).fade(),

                  const SizedBox(height: 20),

                  Text(
                    'Helly & Chilly • v2.0 • Mahabubnagar',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.15),
                      fontSize: 11,
                    ),
                  ),

                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('🌯 Helly & Chilly',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w800)),
        content: Text(
          'Mahabubnagar\'s #1 food destination.\nPremium Shawarmas · Burgers · Coffee · More!\n\nVersion 2.0.0 — Premium Edition',
          style: TextStyle(
            color: Colors.white.withOpacity(0.55),
            height: 1.65,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close',
                style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Sign out?',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w800)),
        content: Text(
          'You\'ll need to log in again to place orders.',
          style: TextStyle(
              color: Colors.white.withOpacity(0.5), fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel',
                style: TextStyle(color: AppColors.textSecondary)),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (r) => false,
            ),
            child: const Text('Sign Out',
                style: TextStyle(
                    color: AppColors.error, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String emoji;
  final String label;
  final String value;
  const _StatCard(
      {required this.emoji, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return DarkGlassCard(
      padding: const EdgeInsets.symmetric(vertical: 18),
      borderRadius: BorderRadius.circular(16),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
                color: AppColors.textHint, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<_Item> items;
  const _Section({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(
            title,
            style: const TextStyle(
              color: AppColors.textHint,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 2.0,
            ),
          ),
        ),
        DarkGlassCard(
          borderRadius: BorderRadius.circular(18),
          child: Column(
            children: items.asMap().entries.map((e) {
              final i = e.key;
              final item = e.value;
              return Column(
                children: [
                  item,
                  if (i < items.length - 1)
                    const Divider(
                        height: 0.5, color: AppColors.border, indent: 52),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _Item extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final String? badge;
  final Color? badgeColor;

  const _Item({
    required this.icon,
    required this.label,
    required this.onTap,
    this.badge,
    this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return TapScale(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AppColors.textSecondary, size: 18),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (badge != null) ...[
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: (badgeColor ?? AppColors.primary).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: (badgeColor ?? AppColors.primary).withOpacity(0.25),
                  ),
                ),
                child: Text(
                  badge!,
                  style: TextStyle(
                    color: badgeColor ?? AppColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
            const Icon(Icons.arrow_forward_ios_rounded,
                size: 13, color: AppColors.textHint),
          ],
        ),
      ),
    );
  }
}
