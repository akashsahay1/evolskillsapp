import 'package:flutter/material.dart';
import '../themes/app_colors.dart';
import '../themes/text_styles.dart';
import 'success.dart';

class CreatePasswordScreen extends StatelessWidget {
  const CreatePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              // Logo
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.layers, color: Colors.black, size: 32),
              ),

              const SizedBox(height: 12),

              const Text('EvolSkills', style: AppTextStyles.title),

              const SizedBox(height: 30),

              // Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    // Shield icon
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: AppColors.darkGrey,
                      child: const Icon(Icons.shield, color: AppColors.primary),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Create New Password',
                      style: AppTextStyles.title,
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Your new password must be different from previously used passwords.',
                      style: AppTextStyles.subtitle,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),

                    // New Password
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('New Password', style: AppTextStyles.label),
                    ),
                    const SizedBox(height: 8),
                    _passwordField('Enter new password'),

                    const SizedBox(height: 16),

                    // Confirm Password
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Confirm Password',
                        style: AppTextStyles.label,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _passwordField('Confirm new password'),

                    const SizedBox(height: 20),

                    // Reset Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () {
                          // Navigate to success screen
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SuccessScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Reset Password',
                          style: AppTextStyles.button,
                        ),
                      ),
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

  // 🔐 Reusable password field
  static Widget _passwordField(String hint) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkGrey,
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        obscureText: true,
        style: const TextStyle(color: AppColors.white),
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.lock, color: AppColors.grey),
          hintText: hint,
          hintStyle: const TextStyle(color: AppColors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }
}
