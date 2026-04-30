import 'package:bee_basket_cx/services/auth_service.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  AuthService authService;

  SplashController(this.authService);

  @override
  void onInit() {
    _checkAuth();
    super.onInit();
  }

  void _checkAuth() async {
    await Future.delayed(
      Duration(seconds: 3),
    ); // Simulate a splash screen delay

    if (authService.currentUser == null) {
      // User is authenticated, navigate to home page
      Get.offAllNamed('/login');
    } else {
      // User is not authenticated, navigate to signin page
      Get.offAllNamed('/home');
    }
  }
}
