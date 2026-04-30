import 'package:bee_basket_cx/controllers/auth_controller.dart';
import 'package:bee_basket_cx/theme/app_colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              // ── App name + tagline ────────────────────────────────────
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Bee icon badge
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.dark,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Center(
                        child: Text('🐝', style: TextStyle(fontSize: 38)),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      'Bee Basket',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w800,
                        color: AppColors.dark,
                        letterSpacing: -0.5,
                        height: 1,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'A Shaz Enterprises',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.dark.withValues(alpha: 0.55),
                        letterSpacing: 2.0,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Subtle divider pill
                    Container(
                      width: 40,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppColors.dark.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      'Fresh groceries, delivered\nright to your door.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.55,
                        color: AppColors.dark.withValues(alpha: 0.6),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Bottom section ────────────────────────────────────────
              Column(
                children: [
                  // Google Sign In button
                  Obx(
                    () => authController.loading.value
                        ? const SizedBox() // Don't show the button when loading
                        : ElevatedButton.icon(
                            onPressed: () {
                              authController.signinWithGoogle();
                              // authController.signup(
                              //   "shaaz@admin.com",
                              //   "aaaaaaaa",
                              // );
                            },

                            icon: Image.asset(
                              'assets/images/google_logo.png',
                              height: 24,
                            ),
                            label: const Text('Continue with Google'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black87,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                                side: const BorderSide(color: Colors.grey),
                              ),
                            ),
                          ),
                  ),

                  const SizedBox(height: 20),

                  // Terms text
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.6,
                        color: AppColors.dark.withValues(alpha: 0.5),
                      ),
                      children: [
                        const TextSpan(
                          text: 'By logging in, you agree to our ',
                        ),
                        TextSpan(
                          text: 'Terms of Service',
                          style: TextStyle(
                            color: AppColors.dark,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.dark,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // TODO: open terms URL
                            },
                        ),
                        const TextSpan(text: ' and '),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: TextStyle(
                            color: AppColors.dark,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.dark,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // TODO: open privacy URL
                            },
                        ),
                        const TextSpan(text: ' of Bee Basket.'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
