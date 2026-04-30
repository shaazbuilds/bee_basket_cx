import 'package:bee_basket_cx/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  // ── Update these with your actual contact details ──
  static const String _supportPhone = '+91 9999999999';
  static const String _supportEmail = 'support@beebasket.com';
  static const String _whatsappNumber = '919999999999'; // no + sign

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.alphaBlend(
        AppColors.primary.withValues(alpha: 0.2),
        Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // ── Header ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new, size: 18),
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Text(
                    'Help & Support',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Contact Us Banner ──
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary,
                            AppColors.primary.withValues(alpha: 0.7),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '👋 How can we help?',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Our support team is available\n9 AM – 9 PM, Mon – Sat',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ── Contact Options ──
                    const _SectionTitle(title: 'Contact Us'),
                    const SizedBox(height: 12),

                    _ContactCard(
                      icon: Icons.phone_outlined,
                      color: Colors.green,
                      title: 'Call Us',
                      subtitle: _supportPhone,
                      onTap: () => _launch('tel:$_supportPhone'),
                    ),
                    const SizedBox(height: 10),
                    _ContactCard(
                      icon: Icons.chat_outlined,
                      color: const Color(0xFF25D366),
                      title: 'WhatsApp',
                      subtitle: 'Chat with us on WhatsApp',
                      onTap: () => _launch(
                        'https://wa.me/$_whatsappNumber?text=Hi, I need help with my BeeBasket order.',
                      ),
                    ),
                    const SizedBox(height: 10),
                    _ContactCard(
                      icon: Icons.email_outlined,
                      color: Colors.blue,
                      title: 'Email Us',
                      subtitle: _supportEmail,
                      onTap: () => _launch(
                        'mailto:$_supportEmail?subject=Support Request - BeeBasket',
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ── FAQ ──
                    const _SectionTitle(title: 'Frequently Asked Questions'),
                    const SizedBox(height: 12),

                    const _FaqItem(
                      question: 'How do I track my order?',
                      answer:
                          'You can track your order status in real-time from the "My Orders" section. We also send you live updates whenever your order status changes.',
                    ),
                    const _FaqItem(
                      question: 'What is the delivery time?',
                      answer:
                          'We typically deliver within 30–60 minutes depending on your location and order size. Delivery times may vary during peak hours.',
                    ),
                    const _FaqItem(
                      question: 'Can I cancel my order?',
                      answer:
                          'You can cancel your order before it is confirmed by contacting our support team immediately. Once the order is being prepared, cancellation may not be possible.',
                    ),
                    const _FaqItem(
                      question: 'What if I receive a wrong or damaged item?',
                      answer:
                          'We\'re sorry about that! Please contact our support team within 24 hours of delivery with a photo of the item. We\'ll arrange a replacement or refund promptly.',
                    ),
                    const _FaqItem(
                      question: 'Is there a minimum order amount?',
                      answer:
                          'There is no minimum order amount. You can order any quantity you need and enjoy free delivery on all orders.',
                    ),
                    const _FaqItem(
                      question: 'How do I update my delivery address?',
                      answer:
                          'Go to Profile → My Addresses to add, edit, or set a default delivery address. You can also add a new address during checkout.',
                    ),
                    const _FaqItem(
                      question: 'What payment methods are accepted?',
                      answer:
                          'We currently support Cash on Delivery (COD). Online payment options like UPI and cards are coming soon.',
                    ),

                    const SizedBox(height: 24),

                    // ── Quick Links ──
                    const _SectionTitle(title: 'Quick Links'),
                    const SizedBox(height: 12),

                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          _QuickLink(
                            icon: Icons.privacy_tip_outlined,
                            label: 'Privacy Policy',
                            onTap: () {},
                          ),
                          const Divider(height: 1, indent: 55),
                          _QuickLink(
                            icon: Icons.description_outlined,
                            label: 'Terms & Conditions',
                            onTap: () {},
                          ),
                          const Divider(height: 1, indent: 55),
                          _QuickLink(
                            icon: Icons.assignment_return_outlined,
                            label: 'Refund Policy',
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar('Error', 'Could not open link');
    }
  }
}

// ─────────────────────────────────────────────
//  Contact Card
// ─────────────────────────────────────────────
class _ContactCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ContactCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  FAQ Item
// ─────────────────────────────────────────────
class _FaqItem extends StatefulWidget {
  final String question;
  final String answer;

  const _FaqItem({required this.question, required this.answer});

  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: ExpansionTile(
          onExpansionChanged: (val) => setState(() => _expanded = val),
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 14,
          ),
          leading: Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.help_outline, color: AppColors.primary, size: 16),
          ),
          title: Text(
            widget.question,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          trailing: AnimatedRotation(
            turns: _expanded ? 0.5 : 0,
            duration: const Duration(milliseconds: 200),
            child: Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
          ),
          children: [
            Text(
              widget.answer,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Quick Link
// ─────────────────────────────────────────────
class _QuickLink extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickLink({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 18),
      ),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
      trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400),
    );
  }
}

// ─────────────────────────────────────────────
//  Section Title
// ─────────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }
}
