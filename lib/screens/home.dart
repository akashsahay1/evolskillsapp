import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../themes/app_colors.dart';
import '../themes/text_styles.dart';

// IMPORT SCREENS
import '../screens/epcn/epcn_test.dart';
import '../screens/career/browse_jobs.dart';
import '../screens/vocab/vocab_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userName = "";

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString("user_name") ?? "User";
    });
  }

  //---------------------------------------------------
  /// PREMIUM SLOW SMOOTH NAVIGATION
  //---------------------------------------------------

  void navigate(BuildContext context, Widget page) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 480),
        reverseTransitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curvedAnimation = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );

          return FadeTransition(
            opacity: curvedAnimation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.15, 0),
                end: Offset.zero,
              ).animate(curvedAnimation),
              child: child,
            ),
          );
        },
      ),
    );
  }

  //---------------------------------------------------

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
                    const SizedBox(height: 4),
                    Text("$userName 🐝", style: AppTextStyles.greetingName),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              _heroCard(),
              _statsRow(),

              _sectionTitle("3T Program Services"),
              _services(context),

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

  //---------------------------------------------------
  /// HERO
  //---------------------------------------------------

  Widget _heroCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primary],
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
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {},
            child: const Text(
              "Get Started",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  //---------------------------------------------------
  /// STATS
  //---------------------------------------------------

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

  //---------------------------------------------------
  /// SERVICES
  //---------------------------------------------------

  Widget _services(BuildContext context) {
    final services = [
      {
        "title": "EPCN Test",
        "subtitle": "Career Clarity",
        "screen": const EpcnScreen(),
      },
      {
        "title": "Career Readiness",
        "subtitle": "Employability",
        "screen": const BrowseJobsScreen(),
      },
      {
        "title": "Hiring Support",
        "subtitle": "Right Talent",
        "screen": const BrowseJobsScreen(),
      },
      {
        "title": "Vocabulary",
        "subtitle": "Build Word Power",
        "screen": const VocabScreen(),
      },
    ];

    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: services.length,
        itemBuilder: (_, index) {
          final service = services[index];

          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => navigate(context, service["screen"] as Widget),
            child: Container(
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
                  Text(
                    service["title"] as String,
                    style: AppTextStyles.cardTitle,
                  ),
                  Text(
                    service["subtitle"] as String,
                    style: AppTextStyles.cardSubtitle,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  //---------------------------------------------------
  /// UNIQUE
  //---------------------------------------------------

  Widget _unique() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _uniqueCard(
            "Holistic Skill Development",
            "Complete growth through structured learning",
          ),
          _uniqueCard("Gamified Learning Eco-System", "Learn while having fun"),
          _uniqueCard(
            "Real-World Problem Solving",
            "Apply skills to actual challenges",
          ),
          _uniqueCard("Enabling Opportunities", "Connect with companies"),
        ],
      ),
    );
  }

  Widget _uniqueCard(String title, String subtitle) {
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
              color: AppColors.primary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.star, color: AppColors.primary),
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

  //---------------------------------------------------
  /// SECTION TITLE
  //---------------------------------------------------

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 6),
      child: Text(title, style: AppTextStyles.sectionTitle),
    );
  }

  //---------------------------------------------------
  /// EVENT CARD
  //---------------------------------------------------

  Widget _eventCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primary],
        ),
        borderRadius: BorderRadius.circular(18),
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
          const SizedBox(height: 10),
          const Text(
            "SkillRoute100 🚀",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Join the global skill development movement!",
            style: TextStyle(color: Colors.black87),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {},
            child: const Text(
              "Learn More",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
