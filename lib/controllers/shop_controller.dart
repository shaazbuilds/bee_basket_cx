import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bee_basket_cx/models/category_model.dart';
import 'package:bee_basket_cx/models/product_model.dart';

class ShopController extends GetxController {
  final _supabase = Supabase.instance.client;

  // ── State ──
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxBool isLoadingCategories = false.obs;
  final RxBool isLoadingProducts = false.obs;
  final RxString selectedCategoryId = ''.obs; // empty = "All"
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchProducts();

    // Re-fetch products whenever search or category changes
    debounce(
      searchQuery,
      (_) => fetchProducts(),
      time: const Duration(milliseconds: 400),
    );

    ever(selectedCategoryId, (_) => fetchProducts());
  }

  // ── Fetch Categories ──
  Future<void> fetchCategories() async {
    try {
      isLoadingCategories(true);
      final response = await _supabase
          .from('categories')
          .select()
          .order('created_at');

      categories.value = (response as List)
          .map((e) => CategoryModel.fromJson(e))
          .toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load categories');
    } finally {
      isLoadingCategories(false);
    }
  }

  // ── Fetch Products ──
  Future<void> fetchProducts() async {
    try {
      isLoadingProducts(true);

      var query = _supabase
          .from('products')
          .select('*, categories(name, emoji)')
          .eq('is_available', true);

      // Filter by category
      if (selectedCategoryId.value.isNotEmpty) {
        query = query.eq('category_id', selectedCategoryId.value);
      }

      // Filter by search
      if (searchQuery.value.isNotEmpty) {
        query = query.ilike('name', '%${searchQuery.value}%');
      }

      final response = await query.order('created_at');

      products.value = (response as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load products');
    } finally {
      isLoadingProducts(false);
    }
  }

  // ── Select Category ──
  void selectCategory(String categoryId) {
    // Tap the same category again to deselect (back to All)
    if (selectedCategoryId.value == categoryId) {
      selectedCategoryId.value = '';
    } else {
      selectedCategoryId.value = categoryId;
    }
  }
}
