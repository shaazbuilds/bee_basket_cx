import 'package:bee_basket_cx/bindings/initial_binding.dart';
import 'package:bee_basket_cx/bindings/splash_binding.dart';
import 'package:bee_basket_cx/screens/auth/login_screen.dart';
import 'package:bee_basket_cx/screens/home/home_screen.dart';
import 'package:bee_basket_cx/screens/nav/orders_screen.dart';
import 'package:bee_basket_cx/screens/splash/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await dotenv.load(fileName: '.env');
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(),
      getPages: [
        GetPage(
          name: '/',
          page: () => const SplashScreen(),
          binding: SplashBinding(),
        ),
        GetPage(
          name: '/login',
          page: () => const LoginScreen(),
          //  middlewares: [AuthMiddleware()],
        ),
        GetPage(
          name: '/home',
          page: () => const HomeScreen(),
          //  middlewares: [AuthMiddleware()],
        ),
        GetPage(
          name: '/orders',
          page: () => OrdersScreen(),
          //  middlewares: [AuthMiddleware()],
        ),
      ],
    );
  }
}
