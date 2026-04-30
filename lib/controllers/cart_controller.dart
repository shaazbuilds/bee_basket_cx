import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bee_basket_cx/models/cart_item_model.dart';

class CartController extends GetxController {
  final _supabase = Supabase.instance.client;

  final RxList<CartItemModel> cartItems = <CartItemModel>[].obs;
  final RxBool isLoading = false.obs;

  // Set of product ids already in cart — for quick lookup in product card
  final RxSet<String> cartProductIds = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCart();
  }

  // ── Fetch Cart ──
  Future<void> fetchCart() async {
    try {
      isLoading(true);
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      final response = await _supabase
          .from('cart')
          .select('*, products(*)')
          .eq('user_id', userId)
          .order('created_at');

      cartItems.value = (response as List)
          .map((e) => CartItemModel.fromJson(e))
          .toList();

      cartProductIds.value = cartItems.map((e) => e.productId).toSet();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load cart');
    } finally {
      isLoading(false);
    }
  }

  // ── Add to Cart ──
  Future<void> addToCart(String productId) async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      // If already in cart, increment quantity
      if (cartProductIds.contains(productId)) {
        await incrementQuantity(productId);
        return;
      }

      await _supabase.from('cart').insert({
        'user_id': userId,
        'product_id': productId,
        'quantity': 1,
      });

      cartProductIds.add(productId);
      await fetchCart();

      Get.snackbar(
        '✅ Added to Cart',
        'Item added successfully',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to add item to cart');
    }
  }

  // ── Increment Quantity ──
  Future<void> incrementQuantity(String productId) async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      final item = cartItems.firstWhere((e) => e.productId == productId);
      final newQty = item.quantity + 1;

      await _supabase
          .from('cart')
          .update({'quantity': newQty})
          .eq('user_id', userId)
          .eq('product_id', productId);

      item.quantity = newQty;
      cartItems.refresh();
    } catch (e) {
      Get.snackbar('Error', 'Failed to update quantity');
    }
  }

  // ── Decrement Quantity ──
  Future<void> decrementQuantity(String productId) async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      final item = cartItems.firstWhere((e) => e.productId == productId);

      if (item.quantity <= 1) {
        await removeFromCart(productId);
        return;
      }

      final newQty = item.quantity - 1;

      await _supabase
          .from('cart')
          .update({'quantity': newQty})
          .eq('user_id', userId)
          .eq('product_id', productId);

      item.quantity = newQty;
      cartItems.refresh();
    } catch (e) {
      Get.snackbar('Error', 'Failed to update quantity');
    }
  }

  // ── Remove from Cart ──
  Future<void> removeFromCart(String productId) async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      await _supabase
          .from('cart')
          .delete()
          .eq('user_id', userId)
          .eq('product_id', productId);

      cartItems.removeWhere((e) => e.productId == productId);
      cartProductIds.remove(productId);
    } catch (e) {
      Get.snackbar('Error', 'Failed to remove item');
    }
  }

  // ── Clear Cart ──
  Future<void> clearCart() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      await _supabase.from('cart').delete().eq('user_id', userId);
      cartItems.clear();
      cartProductIds.clear();
    } catch (e) {
      Get.snackbar('Error', 'Failed to clear cart');
    }
  }

  // ── Getters ──
  int get totalItems => cartItems.fold(0, (sum, e) => sum + e.quantity);

  double get totalPrice => cartItems.fold(0.0, (sum, e) => sum + e.totalPrice);
}
