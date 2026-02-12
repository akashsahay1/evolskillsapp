import 'package:flutter/material.dart';
import 'package:evolskillsapp/themes/app_colors.dart';
import 'package:evolskillsapp/themes/text_styles.dart';

class HelpFaqScreen extends StatefulWidget {
  const HelpFaqScreen({super.key});

  @override
  State<HelpFaqScreen> createState() => _HelpFaqScreenState();
}

class _HelpFaqScreenState extends State<HelpFaqScreen> {
  final List<Map<String, String>> faqs = [
    {
      "q": "What is EPCN Test?",
      "a":
          "EPCN is an AI-powered psychometric test that evaluates your personality and career strengths."
          "EPCN test is a test .........",
    },
    {
      "q": "Is EPCN mandatory?",
      "a":
          "Yes. Completing EPCN increases your job match score significantly."
          "ofcourse yes, if you not complete EPCN test then you will be not able to do job with me ",
    },
    {"q": "How long is the test?", "a": "Around 15-20 minutes."},
    {
      "q": "Can I retake it?",
      "a":
          "Yes, after 30 days."
          "I don't give you a chance again and again",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("Help & FAQ", style: AppTextStyles.title),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          final faq = faqs[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: ExpansionTile(
              iconColor: AppColors.primary,
              collapsedIconColor: Colors.white,
              title: Text(faq["q"]!, style: AppTextStyles.cardTitle),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(faq["a"]!, style: AppTextStyles.cardSubtitle),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
