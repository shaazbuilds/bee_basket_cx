import 'package:bee_basket_cx/notification/notification_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService extends GetxService {
  SupabaseClient supabaseClient;
  User? currentUser;

  // auth_service.dart — add this to onInit to handle auto-login (app reopen)

  @override
  void onInit() {
    currentUser = supabaseClient.auth.currentUser;

    supabaseClient.auth.onAuthStateChange.listen((event) {
      currentUser = event.session?.user;

      // ← add: if session restored on app reopen, re-init notifications
      if (event.event == AuthChangeEvent.signedIn &&
          event.session?.user != null) {
        NotificationService.init();
      }

      // ← add: if signed out, delete token
      if (event.event == AuthChangeEvent.signedOut) {
        NotificationService.deleteToken();
      }
    });

    GoogleSignIn.instance.initialize(
      serverClientId: dotenv.env['WEB_CLIENT'],
      clientId: dotenv.env['ANDROID_CLIENT'],
    );
    super.onInit();
  }

  //   @override
  // void onInit() {
  //   currentUser = supabaseClient.auth.currentUser;
  //   supabaseClient.auth.onAuthStateChange.listen((event) {
  //     // Notify listeners about the auth state change
  //     currentUser = event.session?.user;
  //   });
  //   // Initialize Google Sign In once here, same as your working code
  //   GoogleSignIn.instance.initialize(
  //     serverClientId: dotenv.env['WEB_CLIENT'],
  //     clientId: dotenv.env['ANDROID_CLIENT'],
  //   );
  //   super.onInit();
  // }

  //
  AuthService(this.supabaseClient);

  //
  //

  //login
  Future<bool> signin(String email, String password) async {
    try {
      await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );
      await Future.delayed(const Duration(milliseconds: 200));
      // On success, return true
      return true;
    } catch (e) {
      // Handle login error
      rethrow;
    }
  }

  //signup
  Future<bool> signup(String email, String password) async {
    try {
      await supabaseClient.auth.signUp(email: email, password: password);
      await Future.delayed(const Duration(milliseconds: 200));
      // On success, return true
      return true;
    } catch (e) {
      // Handle signup error
      rethrow;
    }
  }

  // google sign in — exact same logic from your working login page
  Future<bool> signinWithGoogle() async {
    try {
      final GoogleSignInAccount googleSignInAccount = await GoogleSignIn
          .instance
          .authenticate();

      final String idToken = googleSignInAccount.authentication.idToken ?? '';

      final authorization =
          await googleSignInAccount.authorizationClient.authorizationForScopes([
            'email',
            'profile',
          ]) ??
          await googleSignInAccount.authorizationClient.authorizeScopes([
            'email',
            'profile',
          ]);

      final result = await supabaseClient.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: authorization.accessToken,
      );

      if (result.session != null && result.user != null) {
        return true;
      } else {
        throw Exception('Google Sign-In failed: No session returned');
      }
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return false; // user dismissed, not an error
      }
      rethrow; // all other Google errors bubble up
    } catch (e) {
      // Handle other errors
      rethrow;
    }
  }

  // //signout
  Future<bool> signout() async {
    try {
      await supabaseClient.auth.signOut();
      await Future.delayed(const Duration(milliseconds: 200));
      // On success, return true
      return true;
    } catch (e) {
      // Handle signout error
      rethrow;
    }
  }
}
