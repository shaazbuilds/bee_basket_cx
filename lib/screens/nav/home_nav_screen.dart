import 'package:bee_basket_cx/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:bee_basket_cx/widgets/banner_carousel.dart';

class HomeNavScreen extends StatelessWidget {
  const HomeNavScreen({super.key});

  // Grocery categories data
  static const List<Map<String, dynamic>> _categories = [
    {
      'name': 'Snacks',
      'emoji': '🥪',
      'colors': [Color(0xFFFFD580), Color(0xFFFF9F43)],
    },
    {
      'name': 'Breakfast',
      'emoji': '🍳',
      'colors': [Color(0xFFFFECEC), Color(0xFFFFB3B3)],
    },
    {
      'name': 'Drinks',
      'emoji': '🧊',
      'colors': [Color(0xFFD0F0FF), Color(0xFF74D7F7)],
    },
    {
      'name': 'Coffee',
      'emoji': '☕',
      'colors': [Color(0xFFFFDDCC), Color(0xFFFF8C61)],
    },
    {
      'name': 'Canned',
      'emoji': '🥫',
      'colors': [Color(0xFFFFE4F0), Color(0xFFFFAACC)],
    },
    {
      'name': 'Fruits',
      'emoji': '🍅',
      'colors': [Color(0xFFFFECCC), Color(0xFFFF8C42)],
    },
    {
      'name': 'Vegetables',
      'emoji': '🥦',
      'colors': [Color(0xFFD4F5D4), Color(0xFF6ECC6E)],
    },
    {
      'name': 'Fish',
      'emoji': '🐟',
      'colors': [Color(0xFFE8F0FF), Color(0xFF99B8FF)],
    },
    {
      'name': 'Meat',
      'emoji': '🥩',
      'colors': [Color(0xFFFFDDDD), Color(0xFFFF7777)],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary.withValues(alpha: 0.2),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              // top bar - app name and notification icon
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.only(right: 10, top: 10, bottom: 10),

                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'BeeBasket',
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                          Text(
                            'Fresh groceries, delivered right to your door',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textOnPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.notifications,
                      color: AppColors.textOnPrimary,
                      size: 35,
                    ),
                  ],
                ),
              ),

              // search bar
              const SizedBox(height: 20),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: AppColors.textOnPrimary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: 'Search for products...',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // offer banner using sample_banner.jpg
              const SizedBox(height: 20),

              // Auto-play banner carousel from Supabase
              const BannerCarousel(),
              // ── Categories Section ──
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Categories',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'See all',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _categories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.0,
                  ),
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final colors = category['colors'] as List<Color>;
                    return _CategoryCard(
                      name: category['name'] as String,
                      emoji: category['emoji'] as String,
                      gradientColors: colors,
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String name;
  final String emoji;
  final List<Color> gradientColors;

  const _CategoryCard({
    required this.name,
    required this.emoji,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // TODO: Navigate to category screen
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: gradientColors.last.withValues(alpha: 0.4),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 40)),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
