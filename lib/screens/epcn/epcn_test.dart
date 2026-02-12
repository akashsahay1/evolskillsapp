import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';
import '../../themes/text_styles.dart';
import 'epcn_payment.dart';

class EpcnScreen extends StatefulWidget {
  const EpcnScreen({super.key});

  @override
  State<EpcnScreen> createState() => _EpcnScreenState();
}

class _EpcnScreenState extends State<EpcnScreen> {
  int selectedAgeIndex = 2;
  int selectedPlanIndex = 0;

  //-------------------------------------------
  /// DATA
  //-------------------------------------------

  final List<Map<String, String>> ageGroups = [
    {"title": "10–15 yrs", "sub": "School"},
    {"title": "16–18 yrs", "sub": "Jr College"},
    {"title": "18–25 yrs", "sub": "UG/PG"},
    {"title": "25+ yrs", "sub": "Professional"},
  ];

  final List<Map<String, dynamic>> plans = [
    {
      "title": "EPCN Test + Report",
      "price": "₹299",
      "features": [
        "Personality profile (core traits)",
        "Aptitude & interest alignment",
        "Career domain suggestions",
        "Skill-gap identification",
        "Downloadable PDF report",
      ],
    },
    {
      "title": "EPCN Premium",
      "price": "₹599",
      "features": [
        "Everything in Basic",
        "1-on-1 Career Counseling",
        "Advanced Personality Mapping",
        "Priority Support",
      ],
    },
  ];

  //-------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            /// HEADER
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: AppColors.white),
                ),
                Text("EPCN Test", style: AppTextStyles.title),
              ],
            ),

            const SizedBox(height: 20),

            /// HERO
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.heroPurple1, AppColors.heroPurple2],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("EPCN", style: AppTextStyles.button),
                  SizedBox(height: 12),
                  Text(
                    "Personality & Career Naviguide Test",
                    style: AppTextStyles.heroTitle,
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Understand who you are. Discover where you should go next.",
                    style: AppTextStyles.heroDesc,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            /// STEP INDICATOR
            Row(
              children: [
                _stepCircle("1", true),
                _stepLine(),
                _stepCircle("2", false),
                _stepLine(),
                _stepCircle("3", false),
              ],
            ),

            const SizedBox(height: 30),

            /// AGE SELECTOR
            Text("Select Your Age Group", style: AppTextStyles.sectionTitle),

            const SizedBox(height: 14),

            SizedBox(
              height: 82,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: ageGroups.length,
                itemBuilder: (context, index) {
                  final age = ageGroups[index];
                  final isSelected = selectedAgeIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedAgeIndex = index);
                    },
                    child: Container(
                      width: 125,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            age["title"]!,
                            style: TextStyle(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(age["sub"]!, style: AppTextStyles.cardSubtitle),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            /// PLAN TABLE
            Text("Choose Your Plan", style: AppTextStyles.sectionTitle),

            const SizedBox(height: 16),

            Column(
              children: List.generate(plans.length, (index) {
                final plan = plans[index];
                final isSelected = selectedPlanIndex == index;

                return GestureDetector(
                  onTap: () {
                    setState(() => selectedPlanIndex = index);
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 18),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.border,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(plan["title"], style: AppTextStyles.cardTitle),
                            Text(plan["price"], style: AppTextStyles.statValue),
                          ],
                        ),

                        const SizedBox(height: 12),

                        ...List.generate(
                          plan["features"].length,
                          (i) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.check,
                                  color: Colors.green,
                                  size: 18,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  plan["features"][i],
                                  style: AppTextStyles.cardSubtitle,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 12),

            /// CONTINUE BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EpcnPaymentScreen(
                        selectedPlan: plans[selectedPlanIndex],
                        selectedAge: ageGroups[selectedAgeIndex],
                      ),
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
                  "Continue to Payment",
                  style: AppTextStyles.button,
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  //-------------------------------------------

  Widget _stepCircle(String text, bool active) {
    return CircleAvatar(
      radius: 16,
      backgroundColor: active ? AppColors.primary : AppColors.card,
      child: Text(
        text,
        style: TextStyle(
          color: active ? Colors.black : AppColors.grey,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _stepLine() {
    return Expanded(child: Container(height: 2, color: AppColors.border));
  }
}
