import 'package:flutter/material.dart';
import '../themes/app_colors.dart';
import '../themes/text_styles.dart';
import 'create_password.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Back button
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: AppColors.white),
                  label: const Text(
                    'Back',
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
                child: const Icon(Icons.layers, color: Colors.black, size: 36),
              ),

              const SizedBox(height: 12),
              Text('EvolSkills', style: AppTextStyles.logo),

              const SizedBox(height: 30),

              // Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.call, color: AppColors.primary, size: 40),

                    const SizedBox(height: 16),

                    Text('Verify OTP', style: AppTextStyles.title),
                    const SizedBox(height: 8),

                    Text(
                      'We’ve sent a 4-digit code to\nshivarajsrk2633@gmail.com',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.subtitle,
                    ),

                    const SizedBox(height: 20),

                    // OTP boxes
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(4, (_) => _otpBox()),
                    ),

                    const SizedBox(height: 16),

                    Text.rich(
                      TextSpan(
                        text: "Didn't receive the code? ",
                        style: AppTextStyles.subtitle,
                        children: const [
                          TextSpan(
                            text: 'Resend OTP',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 6),
                    const Text(
                      'Expires in 02:45',
                      style: TextStyle(color: AppColors.grey, fontSize: 12),
                    ),

                    const SizedBox(height: 20),

                    // Verify button → Create Password
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const CreatePasswordScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Verify & Continue',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Text.rich(
                TextSpan(
                  text: 'Wrong email? ',
                  style: AppTextStyles.subtitle,
                  children: const [
                    TextSpan(
                      text: 'Change Email',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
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

  // OTP box widget
  static Widget _otpBox() {
    return Container(
      width: 50,
      height: 55,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.input,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text(
        '•',
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
