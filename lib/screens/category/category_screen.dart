import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../data/menu_data.dart';
import '../../models/category.dart';
import '../home/widgets/food_card.dart';
import '../../widgets/glass_widgets.dart';

class CategoryScreen extends StatelessWidget {
  final FoodCategory category;
  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final items = MenuData.getByCategory(category.id);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 220,
            backgroundColor: AppColors.background,
            surfaceTintColor: Colors.transparent,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: TapScale(
                onTap: () => Navigator.pop(context),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.35),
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
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      category.color.withOpacity(0.45),
                      AppColors.background,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 32),
                      Text(
                        category.emoji,
                        style: const TextStyle(fontSize: 72),
                      )
                          .animate()
                          .scale(
                              begin: const Offset(0.5, 0.5),
                              duration: 700.ms,
                              curve: Curves.elasticOut)
                          .fade(),
                      const SizedBox(height: 10),
                      Text(
                        category.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.8,
                        ),
                      ).animate(delay: 100.ms).slideY(begin: 0.2).fade(),
                      const SizedBox(height: 4),
                      Text(
                        '${items.length} delicious item${items.length > 1 ? 's' : ''}',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.45),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ).animate(delay: 150.ms).fade(),
                    ],
                  ),
                ),
              ),
              title: Text(
                category.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 17,
                ),
              ),
              centerTitle: true,
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => FoodCard(item: items[i], index: i, isHorizontal: true),
              childCount: items.length,
            ),
          ),

          const SliverPadding(padding: EdgeInsets.only(bottom: 28)),
        ],
      ),
    );
  }
}
