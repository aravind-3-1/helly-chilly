import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../models/food_item.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/food_image_placeholder.dart';
import '../../widgets/glass_widgets.dart';
import '../cart/cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final FoodItem item;

  const ProductDetailScreen({super.key, required this.item});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _addCtrl;
  bool _isAdding = false;
  bool _wishlisted = false;

  @override
  void initState() {
    super.initState();
    _addCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _addCtrl.dispose();
    super.dispose();
  }

  void _addToCart(CartProvider cart) async {
    setState(() => _isAdding = true);
    HapticFeedback.mediumImpact();
    await _addCtrl.forward();
    cart.addItem(widget.item);
    await Future.delayed(const Duration(milliseconds: 300));
    if (mounted) {
      await _addCtrl.reverse();
      setState(() => _isAdding = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, _) {
        final qty = cart.getQuantity(widget.item.id);
        return Scaffold(
          backgroundColor: AppColors.background,
          body: Stack(
            children: [
              // ── Hero image background ───────────────────────
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 340,
                child: Hero(
                  tag: 'food_image_${widget.item.id}',
                  child: FoodImagePlaceholder(
                    categoryId: widget.item.category,
                    name: widget.item.name,
                    height: 340,
                  ),
                ),
              ),

              // ── Scroll content ──────────────────────────────
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    expandedHeight: 300,
                    pinned: true,
                    backgroundColor: Colors.transparent,
                    surfaceTintColor: Colors.transparent,
                    elevation: 0,
                    leading: Padding(
                      padding: const EdgeInsets.all(8),
                      child: TapScale(
                        onTap: () => Navigator.pop(context),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: BackdropFilter(
                            filter:
                                ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.15),
                                ),
                              ),
                              child: const Icon(Icons.arrow_back_ios_rounded,
                                  color: Colors.white, size: 16),
                            ),
                          ),
                        ),
                      ),
                    ),
                    actions: [
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: TapScale(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            setState(() => _wishlisted = !_wishlisted);
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: BackdropFilter(
                              filter:
                                  ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: _wishlisted
                                      ? AppColors.error.withOpacity(0.3)
                                      : Colors.black.withOpacity(0.4),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: _wishlisted
                                        ? AppColors.error.withOpacity(0.5)
                                        : Colors.white.withOpacity(0.15),
                                  ),
                                ),
                                child: Icon(
                                  _wishlisted
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  color: _wishlisted
                                      ? AppColors.error
                                      : Colors.white,
                                  size: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    flexibleSpace: const FlexibleSpaceBar(
                      background: SizedBox.shrink(),
                    ),
                  ),

                  SliverToBoxAdapter(
                    child: Container(
                      decoration: const BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.vertical(
                            top: Radius.circular(32)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ── Drag handle ───────────────────
                            Center(
                              child: Container(
                                width: 40,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: AppColors.border,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),

                            // ── Badges row ────────────────────
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                _DetailBadge(
                                  label:
                                      widget.item.isVeg ? '🟢 Veg' : '🔴 Non-Veg',
                                  color: widget.item.isVeg
                                      ? AppColors.success
                                      : AppColors.error,
                                ),
                                if (widget.item.isBestseller)
                                  const _DetailBadge(
                                    label: '⚡ Bestseller',
                                    color: AppColors.primary,
                                  ),
                                if (widget.item.isSpicy)
                                  const _DetailBadge(
                                    label: '🌶 Spicy',
                                    color: AppColors.error,
                                  ),
                              ],
                            ).animate().fade(delay: 100.ms),

                            const SizedBox(height: 16),

                            // ── Name ───────────────────────────
                            Text(
                              widget.item.name,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.8,
                                height: 1.15,
                              ),
                            ).animate().slideY(begin: 0.2).fade(delay: 150.ms),

                            const SizedBox(height: 16),

                            // ── Rating + prep time row ─────────
                            Row(
                              children: [
                                DarkGlassCard(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  borderRadius: BorderRadius.circular(12),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.star_rounded,
                                          size: 16,
                                          color: Color(0xFFFFC107)),
                                      const SizedBox(width: 5),
                                      Text(
                                        widget.item.rating.toString(),
                                        style: const TextStyle(
                                          color: AppColors.textPrimary,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 14,
                                        ),
                                      ),
                                      Text(
                                        ' (${widget.item.reviewCount})',
                                        style: const TextStyle(
                                          color: AppColors.textSecondary,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 10),
                                DarkGlassCard(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  borderRadius: BorderRadius.circular(12),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.access_time_rounded,
                                          size: 14,
                                          color: AppColors.textSecondary),
                                      SizedBox(width: 5),
                                      Text(
                                        '15–20 min',
                                        style: TextStyle(
                                          color: AppColors.textSecondary,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ).animate().fade(delay: 200.ms),

                            const SizedBox(height: 24),

                            // ── Price ──────────────────────────
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                ShaderMask(
                                  shaderCallback: (b) =>
                                      AppColors.primaryGradient.createShader(b),
                                  child: Text(
                                    '₹${widget.item.price}',
                                    style: const TextStyle(
                                      fontSize: 36,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.white,
                                      letterSpacing: -1.0,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.success.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                        color: AppColors.success
                                            .withOpacity(0.2)),
                                  ),
                                  child: const Text(
                                    'Incl. all taxes',
                                    style: TextStyle(
                                      color: AppColors.success,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ).animate().fade(delay: 250.ms),

                            const SizedBox(height: 24),
                            const Divider(color: AppColors.border, height: 1),
                            const SizedBox(height: 24),

                            // ── Description ────────────────────
                            const Text(
                              'About this item',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              widget.item.description,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.55),
                                fontSize: 14.5,
                                height: 1.75,
                                fontWeight: FontWeight.w400,
                              ),
                            ).animate().fade(delay: 300.ms),

                            const SizedBox(height: 24),

                            // ── Tags ───────────────────────────
                            if (widget.item.tags.isNotEmpty) ...[
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: widget.item.tags
                                    .map((tag) => Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: AppColors.card,
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            border: Border.all(
                                                color: AppColors.border,
                                                width: 0.6),
                                          ),
                                          child: Text(
                                            tag,
                                            style: const TextStyle(
                                              color: AppColors.textSecondary,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ))
                                    .toList(),
                              ).animate().fade(delay: 350.ms),
                            ],

                            const SizedBox(height: 120),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // ── Bottom CTA ──────────────────────────────────────
          bottomNavigationBar: _BottomCta(
            item: widget.item,
            qty: qty,
            cart: cart,
            isAdding: _isAdding,
            onAdd: () => _addToCart(cart),
          ),
        );
      },
    );
  }
}

class _BottomCta extends StatelessWidget {
  final FoodItem item;
  final int qty;
  final CartProvider cart;
  final bool isAdding;
  final VoidCallback onAdd;

  const _BottomCta({
    required this.item,
    required this.qty,
    required this.cart,
    required this.isAdding,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          decoration: BoxDecoration(
            color: AppColors.surface.withOpacity(0.9),
            border: const Border(
              top: BorderSide(color: AppColors.glassBorder, width: 0.6),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                if (qty > 0) ...[
                  DarkGlassCard(
                    borderRadius: BorderRadius.circular(14),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            cart.decreaseQuantity(item.id);
                          },
                          child: const Padding(
                            padding: EdgeInsets.all(12),
                            child: Icon(Icons.remove_rounded,
                                color: AppColors.primary, size: 18),
                          ),
                        ),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          transitionBuilder: (child, anim) =>
                              ScaleTransition(scale: anim, child: child),
                          child: Text(
                            '$qty',
                            key: ValueKey(qty),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            cart.addItem(item);
                          },
                          child: const Padding(
                            padding: EdgeInsets.all(12),
                            child: Icon(Icons.add_rounded,
                                color: AppColors.primary, size: 18),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: TapScale(
                    onTap: qty == 0
                        ? onAdd
                        : () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const CartScreen()),
                            ),
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.primaryLight],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.4),
                            blurRadius: 20,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Center(
                        child: isAdding
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    qty > 0
                                        ? Icons.shopping_bag_rounded
                                        : Icons.add_shopping_cart_rounded,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    qty > 0
                                        ? 'Go to Cart  ·  ₹${cart.subTotal}'
                                        : 'Add to Cart  ·  ₹${item.price}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.2,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _DetailBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3), width: 0.8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
