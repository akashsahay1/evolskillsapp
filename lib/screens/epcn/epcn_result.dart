import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';
import '../../themes/text_styles.dart';

class EpcnResult extends StatelessWidget {
  final List<int> answers;

  const EpcnResult({super.key, required this.answers});

  //--------------------------------------------------
  /// PERSONALITY CALCULATION
  //--------------------------------------------------

  String getPersonality() {
    int score = answers.fold(0, (sum, val) => sum + val);

    if (score <= 2) {
      return "The Thinker 🧠";
    } else if (score <= 4) {
      return "The Planner 📊";
    } else {
      return "The Leader 🚀";
    }
  }

  //--------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final personality = getPersonality();

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),

              //--------------------------------------------------
              /// TROPHY ICON
              //--------------------------------------------------
              Container(
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withValues(alpha: 0.15),
                ),
                child: const Icon(
                  Icons.emoji_events,
                  size: 70,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 30),

              //--------------------------------------------------
              const Text(
                "Your Personality Type",
                style: AppTextStyles.subtitle,
              ),

              const SizedBox(height: 10),

              Text(
                personality,
                style: AppTextStyles.heroTitle,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              const Text(
                "This result is based on your responses during the EPCN assessment.",
                style: AppTextStyles.cardSubtitle,
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              //--------------------------------------------------
              /// DONE BUTTON
              //--------------------------------------------------
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    /// Go back to Home
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text("Finish", style: AppTextStyles.button),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
