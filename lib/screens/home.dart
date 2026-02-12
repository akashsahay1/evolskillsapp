import 'package:flutter/material.dart';
import '../themes/app_colors.dart';
import '../themes/text_styles.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// GREETING
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Welcome back,", style: AppTextStyles.greetingSmall),
                    SizedBox(height: 4),
                    Text("Akash Sahay 🐝", style: AppTextStyles.greetingName),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              _heroCard(),
              _statsRow(),

              _sectionTitle("3T Program Services", viewAll: true),
              _services(),

              _sectionTitle("What Makes Us Unique"),
              _unique(),

              _sectionTitle("Upcoming Event"),
              _eventCard(),
            ],
          ),
        ),
      ),
    );
  }
}

/// HERO

Widget _heroCard() {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [
          AppColors.heroPurple1,
          AppColors.heroPurple2,
          AppColors.heroPurple3,
        ],
      ),
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            "INNOEDUHRTECH PLATFORM",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          "A First-of-its-kind Skill Development Platform",
          style: AppTextStyles.heroTitle,
        ),

        const SizedBox(height: 6),

        const Text(
          "Your go-to platform for innovation, skill development and opportunities!",
          style: AppTextStyles.heroDesc,
        ),

        const SizedBox(height: 14),

        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {},
          child: const Text("Get Started", style: AppTextStyles.button),
        ),
      ],
    ),
  );
}

/// STATS

Widget _statsRow() {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      children: [
        Expanded(child: _statBox("250+", "5AM Sessions Attended")),
        const SizedBox(width: 10),
        Expanded(child: _statBox("100+", "Opportunities Provided")),
        const SizedBox(width: 10),
        Expanded(child: _statBox("50+", "Companies Associated")),
      ],
    ),
  );
}

Widget _statBox(String value, String label) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: AppColors.border),
    ),
    child: Column(
      children: [
        Text(value, style: AppTextStyles.statValue),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.cardSubtitle,
        ),
      ],
    ),
  );
}

/// SERVICES

Widget _services() {
  return SizedBox(
    height: 140,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        _serviceCard("EPCN Test", "Career Clarity"),
        _serviceCard("Career Readiness", "Employability"),
        _serviceCard("Hiring Support", "Right Talent"),
        _serviceCard("Vocabulary", "Build Word Power"),
      ],
    ),
  );
}

Widget _serviceCard(String title, String subtitle) {
  return Container(
    width: 150,
    margin: const EdgeInsets.only(right: 12),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: AppColors.border),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.star, color: AppColors.primary),
        const Spacer(),
        Text(title, style: AppTextStyles.cardTitle),
        Text(subtitle, style: AppTextStyles.cardSubtitle),
      ],
    ),
  );
}

/// UNIQUE

Widget _unique() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Column(
      children: [
        _uniqueCard(
          "Holistic Skill Development",
          "Complete growth through structured learning",
          AppColors.primary,
        ),
        _uniqueCard(
          "Gamified Learning Eco-System",
          "Learn while having fun",
          AppColors.purple,
        ),
        _uniqueCard(
          "Real-World Problem Solving",
          "Apply skills to actual challenges",
          AppColors.green,
        ),
        _uniqueCard(
          "Enabling Opportunities",
          "Connect with companies",
          AppColors.blue,
        ),
      ],
    ),
  );
}

Widget _uniqueCard(String title, String subtitle, Color color) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: AppColors.border),
    ),
    child: Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(Icons.star, color: color),
        ),
        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.cardTitle),
              Text(subtitle, style: AppTextStyles.cardSubtitle),
            ],
          ),
        ),
      ],
    ),
  );
}

/// SECTION TITLE

Widget _sectionTitle(String title, {bool viewAll = false}) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(20, 10, 20, 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.sectionTitle),
        if (viewAll)
          const Text(
            "View All",
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
      ],
    ),
  );
}

/// EVENT

Widget _eventCard() {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [AppColors.primary, AppColors.orange],
      ),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.black26,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            "CAMPAIGN",
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "SkillRoute100 🚀",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          "Join the global skill development movement!",
          style: TextStyle(color: Colors.black87),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
          onPressed: () {},
          child: const Text("Learn More"),
        ),
      ],
    ),
  );
}
