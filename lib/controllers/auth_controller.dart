import 'package:bee_basket_cx/notification/notification_service.dart';
import 'package:bee_basket_cx/services/auth_service.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  AuthService authService;
  var loading = false.obs;

  AuthController(this.authService);

  void signin(String email, String password) async {
    loading.value = true;
    try {
      bool loggedIn = await authService.signin(email, password);
      if (loggedIn) {
        Get.offAllNamed('/home');
        await NotificationService.init(); // ← add
      }
    } on AuthApiException catch (e) {
      Get.snackbar('Sorry!', e.message);
    } catch (e) {
      Get.snackbar('Sorry!', 'An unexpected error occurred. ${e.toString()}');
    } finally {
      loading.value = false;
    }
  }

  void signup(String email, String password) async {
    loading.value = true;
    try {
      bool loggedIn = await authService.signup(email, password);
      if (loggedIn) {
        Get.offAllNamed('/home');
        await NotificationService.init(); // ← add
      }
    } on AuthApiException catch (e) {
      Get.snackbar('Sorry!', e.message);
    } catch (e) {
      Get.snackbar('Sorry!', 'An unexpected error occurred. ${e.toString()}');
    } finally {
      loading.value = false;
    }
  }

  // auth_controller.dart
  void signinWithGoogle() async {
    loading.value = true;
    try {
      bool loggedIn = await authService.signinWithGoogle();
      if (loggedIn) {
        Get.offAllNamed('/home'); // ✅ navigate first
        await NotificationService.init(); // ✅ then ask permission
      }
    } on AuthApiException catch (e) {
      Get.snackbar('Sorry!', e.message);
    } on GoogleSignInException catch (e) {
      Get.snackbar('Sorry!', e.code.toString());
    } catch (e) {
      Get.snackbar('Sorry!', 'An unexpected error occurred. ${e.toString()}');
    } finally {
      loading.value = false;
    }
  }

  void signout() async {
    loading.value = true;
    try {
      await NotificationService.deleteToken(); // ← add before signout
      await authService.signout();
      Get.offAllNamed('/signin');
    } on AuthApiException catch (e) {
      Get.snackbar('Sorry!', e.message);
    } catch (e) {
      Get.snackbar('Sorry!', 'An unexpected error occurred. ${e.toString()}');
    } finally {
      loading.value = false;
    }
  }
}
