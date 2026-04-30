import 'package:bee_basket_cx/controllers/auth_controller.dart';
import 'package:bee_basket_cx/controllers/cart_controller.dart';
import 'package:bee_basket_cx/controllers/nav_controller.dart';
import 'package:bee_basket_cx/controllers/order_controller.dart';
import 'package:bee_basket_cx/controllers/profile_controller.dart';
import 'package:bee_basket_cx/services/auth_service.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(Supabase.instance.client);
    Get.put(AuthService(Get.find()));
    Get.put(AuthController(Get.find()));
    Get.put(NavController());
    Get.put(CartController());
    Get.put(OrderController());
    Get.put(ProfileController());
  }
}
