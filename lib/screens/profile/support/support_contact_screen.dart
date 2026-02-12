import 'package:flutter/material.dart';
import 'package:evolskillsapp/themes/app_colors.dart';
import 'package:evolskillsapp/themes/text_styles.dart';

class SupportContactScreen extends StatelessWidget {
  const SupportContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("Contact Support", style: AppTextStyles.title),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            //-----------------------------------------
            /// EMAIL CARD
            //-----------------------------------------
            _supportCard(
              icon: Icons.email,
              title: "Email Us",
              subtitle: "support@evolskills.com",
            ),

            const SizedBox(height: 16),

            //-----------------------------------------
            /// CALL CARD
            //-----------------------------------------
            _supportCard(
              icon: Icons.call,
              title: "Call Support",
              subtitle: "+91 729418****",
            ),

            const SizedBox(height: 16),

            //-----------------------------------------
            /// CHAT CARD
            //-----------------------------------------
            _supportCard(
              icon: Icons.chat,
              title: "Live Chat",
              subtitle: "Available 9AM - 6PM",
            ),
          ],
        ),
      ),
    );
  }

  Widget _supportCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: .15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),

          const SizedBox(width: 14),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.cardTitle),
              Text(subtitle, style: AppTextStyles.cardSubtitle),
            ],
          ),
        ],
      ),
    );
  }
}
