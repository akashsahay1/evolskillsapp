import 'package:flutter/material.dart';
import '../themes/app_colors.dart';
import '../themes/text_styles.dart';
import 'otp.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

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
              // Back button
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: AppColors.white),
                  label: const Text(
                    'Back to Login',
                    style: TextStyle(color: AppColors.white),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Logo
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.layers, size: 32, color: Colors.black),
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
                    // Lock icon
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: AppColors.darkGrey,
                      child: const Icon(Icons.lock, color: AppColors.primary),
                    ),

                    const SizedBox(height: 16),

                    const Text('Forgot Password?', style: AppTextStyles.title),

                    const SizedBox(height: 8),

                    const Text(
                      "No worries! Enter your registered email address and we'll send you a verification code to reset your password.",
                      style: AppTextStyles.subtitle,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),

                    // Email label
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Email Address', style: AppTextStyles.label),
                    ),

                    const SizedBox(height: 8),

                    // Email field
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.darkGrey,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const TextField(
                        style: TextStyle(color: AppColors.white),
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.email, color: AppColors.grey),
                          hintText: 'Enter your email',
                          hintStyle: TextStyle(color: AppColors.grey),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Button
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
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const OtpScreen(),
                            ),
                          );
                        },
                        child: const Text('Send Verification Code'),
                      ),
                    ),
                  ],
                ),
              ), // ✅ Card container properly closed

              const SizedBox(height: 24),

              // Bottom link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Remember your password? ',
                    style: TextStyle(color: AppColors.grey),
                  ),
                  Text('Sign In', style: AppTextStyles.link),
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
