import 'package:flutter/material.dart';
import '../themes/app_colors.dart';
import '../themes/text_styles.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.green.withValues(alpha: .2),
                      child: const Icon(
                        Icons.check,
                        size: 36,
                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Password Reset\nSuccessfully!',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.title,
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Your password has been changed successfully.\nYou can now login with your new password.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.subtitle,
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/welcome',
                            (route) => false,
                          );
                        },
                        child: const Text(
                          'Back to Login',
                          style: AppTextStyles.button,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              Text.rich(
                TextSpan(
                  text: 'Need help? ',
                  style: AppTextStyles.subtitle,
                  children: const [
                    TextSpan(
                      text: 'Contact Support',
                      style: AppTextStyles.link,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
