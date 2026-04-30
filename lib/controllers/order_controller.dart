import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bee_basket_cx/models/order_model.dart';
import 'package:bee_basket_cx/controllers/cart_controller.dart';

class OrderController extends GetxController {
  final _supabase = Supabase.instance.client;

  final RxList<OrderModel> orders = <OrderModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isPlacingOrder = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
    _subscribeToOrderUpdates();
  }

  // ── Add this reactive filter field ──
  final Rx<OrderStatus?> selectedFilter = Rx<OrderStatus?>(null);

  // ── Add this getter below it ──
  List<OrderModel> get filteredOrders {
    if (selectedFilter.value == null) return orders;
    return orders.where((o) => o.status == selectedFilter.value).toList();
  }

  // ── Fetch Orders ──
  Future<void> fetchOrders() async {
    try {
      isLoading(true);
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      final response = await _supabase
          .from('orders')
          .select('*, order_items(*, products(*))')
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      orders.value = (response as List)
          .map((e) => OrderModel.fromJson(e))
          .toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load orders');
    } finally {
      isLoading(false);
    }
  }

  // ── Place Order ──
  Future<bool> placeOrder({
    required String deliveryName,
    required String deliveryPhone,
    required String deliveryAddress,
    String? note,
  }) async {
    try {
      isPlacingOrder(true);
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return false;

      final cartController = Get.find<CartController>();
      if (cartController.cartItems.isEmpty) return false;

      // 1. Insert order
      final orderResponse = await _supabase
          .from('orders')
          .insert({
            'user_id': userId,
            'status': 'pending',
            'total_amount': cartController.totalPrice,
            'delivery_name': deliveryName,
            'delivery_phone': deliveryPhone,
            'delivery_address': deliveryAddress,
            'note': note?.isEmpty == true ? null : note,
          })
          .select()
          .single();

      final orderId = orderResponse['id'] as String;

      // 2. Insert order items
      final orderItems = cartController.cartItems
          .map(
            (item) => {
              'order_id': orderId,
              'product_id': item.productId,
              'quantity': item.quantity,
              'unit_price': item.product?.price ?? 0,
            },
          )
          .toList();

      await _supabase.from('order_items').insert(orderItems);

      // 3. Clear cart
      await cartController.clearCart();

      // 4. Refresh orders
      await fetchOrders();

      return true;
    } catch (e) {
      Get.snackbar('Error', 'Failed to place order. Try again.');
      return false;
    } finally {
      isPlacingOrder(false);
    }
  }

  // ── Realtime order status updates ──
  void _subscribeToOrderUpdates() {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return;

    _supabase
        .channel('orders:$userId') // unique channel per user
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'orders',
          callback: (payload) {
            debugPrint('🔴 Realtime fired: ${payload.newRecord}');

            final newRecord = payload.newRecord;

            // Guard: only process this user's orders
            if (newRecord['user_id'] != userId) return;

            final updatedId = newRecord['id'] as String;
            final updatedStatus = newRecord['status'] as String;

            final index = orders.indexWhere((o) => o.id == updatedId);
            if (index == -1) {
              // Order not in list yet, just re-fetch
              fetchOrders();
              return;
            }

            final old = orders[index];
            orders[index] = OrderModel(
              id: old.id,
              userId: old.userId,
              status: OrderStatus.fromString(updatedStatus),
              totalAmount: old.totalAmount,
              deliveryAddress: old.deliveryAddress,
              deliveryName: old.deliveryName,
              deliveryPhone: old.deliveryPhone,
              note: old.note,
              createdAt: old.createdAt,
              updatedAt: DateTime.now(),
              items: old.items,
            );
            orders.refresh();

            Get.snackbar(
              '🛍️ Order Update',
              'Your order is now: ${OrderStatus.fromString(updatedStatus).label}',
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.white,
              duration: const Duration(seconds: 3),
            );
          },
        )
        .subscribe((status, [error]) {
          // This callback tells you if subscription succeeded or failed
          debugPrint('📡 Realtime status: $status, error: $error');
        });
  }

  @override
  void onClose() {
    final userId = _supabase.auth.currentUser?.id;
    _supabase.channel('orders:$userId').unsubscribe();
    super.onClose();
  }
}
