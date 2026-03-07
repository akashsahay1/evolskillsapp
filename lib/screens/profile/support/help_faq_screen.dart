import 'package:evolskillsapp/models/faq.dart';
import 'package:evolskillsapp/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:evolskillsapp/themes/app_colors.dart';
import 'package:evolskillsapp/themes/text_styles.dart';

class HelpFaqScreen extends StatefulWidget {
  const HelpFaqScreen({super.key});

  @override
  State<HelpFaqScreen> createState() => _HelpFaqScreenState();
}

class _HelpFaqScreenState extends State<HelpFaqScreen> {
  List<Faq> faqs = [];

  void loadFaqs() async {
    faqs = await ApiService.getfaqs();
  }

  @override
  void initState() {
    super.initState();
    loadFaqs();
  }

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

          debugPrint(faq.question);
          debugPrint(faq.answer);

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
              title: Text(faq.question, style: AppTextStyles.cardTitle),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(faq.answer, style: AppTextStyles.cardSubtitle),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
