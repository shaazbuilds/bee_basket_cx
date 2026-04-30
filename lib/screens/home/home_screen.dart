import 'package:bee_basket_cx/controllers/nav_controller.dart';
import 'package:bee_basket_cx/screens/nav/cart_screen.dart';
import 'package:bee_basket_cx/screens/nav/home_nav_screen.dart';
import 'package:bee_basket_cx/screens/nav/orders_screen.dart';
import 'package:bee_basket_cx/screens/nav/profile_screen.dart';
import 'package:bee_basket_cx/screens/nav/shop_screen.dart';
import 'package:bee_basket_cx/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Import your actual screens here

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final List<Widget> _screens = [
    const HomeNavScreen(),
    ShopScreen(), // Replace with actual ShopScreen widget
    CartScreen(), // Replace with actual CartScreen widget
    OrdersScreen(), // Replace with actual OrdersScreen widget
    ProfileScreen(), // Replace with actual ProfileScreen widget
    //   Center(child: Text('Shop Screen Placeholder')),
    //const Center(child: Text('Cart Screen Placeholder')),
    // const Center(child: Text('Orders Screen Placeholder')),
    //const Center(child: Text('Profile Screen Placeholder')),
  ];

  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavController());

    return Obx(
      () => Scaffold(
        body: _screens[navController.currentIndex.value],
        bottomNavigationBar: _BottomNav(navController: navController),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final NavController navController;
  const _BottomNav({required this.navController});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BottomNavigationBar(
        currentIndex: navController.currentIndex.value,
        onTap: navController.changePage,
        type: BottomNavigationBarType.fixed, // needed for 4+ items
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textHint,
        selectedLabelStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w400,
        ),
        elevation: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            activeIcon: Icon(Icons.category),
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
