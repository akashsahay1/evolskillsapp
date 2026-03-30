import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';
import '../../themes/text_styles.dart';
import '../../services/api_service.dart';
import 'epcn_payment.dart';

class EpcnScreen extends StatefulWidget {
  const EpcnScreen({super.key});

  @override
  State<EpcnScreen> createState() => _EpcnScreenState();
}

class _EpcnScreenState extends State<EpcnScreen> {
  int selectedAgeIndex = 2;
  bool isLoadingPrice = true;
  double amount = 0;
  bool hasPaid = false;

  //-------------------------------------------

  final List<Map<String, String>> ageGroups = [
    {"title": "10-15 yrs", "sub": "School"},
    {"title": "16-18 yrs", "sub": "Jr College"},
    {"title": "18-25 yrs", "sub": "UG/PG"},
    {"title": "25+ yrs", "sub": "Professional"},
  ];

  final List<String> features = [
    "Personality profile (core traits)",
    "Aptitude & interest alignment",
    "Career domain suggestions",
    "Skill-gap identification",
    "Downloadable PDF report",
  ];

  //-------------------------------------------

  @override
  void initState() {
    super.initState();
    _loadPricing();
  }

  Future<void> _loadPricing() async {
    final result = await ApiService.getEpcnPricing();

    if (!mounted) return;

    if (result['status'] == 1) {
      setState(() {
        amount = (result['amount'] as num).toDouble();
        hasPaid = result['has_paid'] == true;
        isLoadingPrice = false;
      });

      // TODO: In production, auto-redirect if already paid
      // if (hasPaid) {
      //   Navigator.pushReplacement(context,
      //     MaterialPageRoute(builder: (_) => const EpcnTestTaking()));
      // }
    } else {
      setState(() => isLoadingPrice = false);
    }
  }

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
                  colors: [AppColors.primary, AppColors.primary],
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

            /// PLAN CARD
            Text("Your Plan", style: AppTextStyles.sectionTitle),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.primary, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Flexible(
                        child: Text("EPCN Test + Report", style: AppTextStyles.cardTitle),
                      ),
                      isLoadingPrice
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.primary,
                              ),
                            )
                          : Text(
                              "₹${amount.toStringAsFixed(0)}",
                              style: AppTextStyles.statValue,
                            ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  ...features.map((feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check, color: AppColors.primary, size: 18),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(feature, style: AppTextStyles.cardSubtitle),
                        ),
                      ],
                    ),
                  )),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// CONTINUE BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isLoadingPrice
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EpcnPaymentScreen(
                              selectedPlan: {
                                "title": "EPCN Test + Report",
                                "price": "₹${amount.toStringAsFixed(0)}",
                              },
                              selectedAge: ageGroups[selectedAgeIndex],
                            ),
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  disabledBackgroundColor: AppColors.card,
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
