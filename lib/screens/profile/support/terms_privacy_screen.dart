import 'package:flutter/material.dart';
import 'package:evolskillsapp/themes/app_colors.dart';
import 'package:evolskillsapp/themes/text_styles.dart';

class TermsPrivacyScreen extends StatelessWidget {
  const TermsPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.white),
        title: const Text("Terms & Privacy", style: AppTextStyles.title),
      ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),

        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              /// INTRO
              Text(
                "By using EvolSkills, you agree to our terms and privacy policies. "
                "We are committed to protecting your data and providing a safe learning environment.",
                style: AppTextStyles.cardSubtitle,
              ),

              SizedBox(height: 20),

              /// SECTION 1
              Text("User Responsibility", style: AppTextStyles.cardTitle),

              SizedBox(height: 8),

              Text(
                "Users must provide accurate information while registering and using the platform. "
                "EvolSkills is designed for educational and professional growth, and misuse of the "
                "platform may result in restricted access or account suspension.",
                style: AppTextStyles.cardSubtitle,
              ),

              SizedBox(height: 20),

              /// SECTION 2
              Text("Data Collection & Usage", style: AppTextStyles.cardTitle),

              SizedBox(height: 8),

              Text(
                "We collect essential personal information such as your name, email, and usage data "
                "to enhance your experience. This allows us to personalize recommendations, improve "
                "platform performance, and maintain strong security standards.",
                style: AppTextStyles.cardSubtitle,
              ),

              SizedBox(height: 20),

              /// SECTION 3
              Text("Privacy Protection", style: AppTextStyles.cardTitle),

              SizedBox(height: 8),

              Text(
                "Your information is handled responsibly and is never sold to third parties. "
                "Data may only be shared when required for legal compliance or essential service delivery. "
                "While we implement industry-standard security measures, users should also safeguard their credentials.",
                style: AppTextStyles.cardSubtitle,
              ),

              SizedBox(height: 20),

              /// SECTION 4
              Text("Intellectual Property", style: AppTextStyles.cardTitle),

              SizedBox(height: 8),

              Text(
                "All content available on EvolSkills — including courses, assessments, reports, "
                "branding, and design — is protected by intellectual property laws. Unauthorized copying, "
                "distribution, or reproduction is strictly prohibited.",
                style: AppTextStyles.cardSubtitle,
              ),

              SizedBox(height: 20),

              /// SECTION 5
              Text("Policy Updates", style: AppTextStyles.cardTitle),

              SizedBox(height: 8),

              Text(
                "EvolSkills reserves the right to update these Terms & Privacy policies at any time. "
                "Continued use of the platform after updates indicates acceptance of the revised terms. "
                "We encourage users to review this page periodically.",
                style: AppTextStyles.cardSubtitle,
              ),

              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
