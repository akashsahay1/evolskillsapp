import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';
import '../../themes/text_styles.dart';
import 'epcn_test_taking.dart';

class EpcnPaymentScreen extends StatefulWidget {
  final Map<String, dynamic> selectedPlan;
  final Map<String, String> selectedAge;

  const EpcnPaymentScreen({
    super.key,
    required this.selectedPlan,
    required this.selectedAge,
  });

  @override
  State<EpcnPaymentScreen> createState() => _EpcnPaymentScreenState();
}

class _EpcnPaymentScreenState extends State<EpcnPaymentScreen> {
  bool isProcessing = false;

  //-----------------------------------------

  Future<void> handlePayment() async {
    setState(() => isProcessing = true);

    /// Simulate payment gateway
    await Future.delayed(const Duration(seconds: 2));

    /// ⭐ MOST IMPORTANT LINE
    if (!mounted) return;

    setState(() => isProcessing = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const EpcnTestTaking()),
    );
  }

  //-----------------------------------------

  @override
  Widget build(BuildContext context) {
    final plan = widget.selectedPlan;
    final age = widget.selectedAge;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("Secure Payment", style: AppTextStyles.title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              //--------------------------------------------------
              /// PAYMENT SUMMARY CARD
              //--------------------------------------------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(plan["title"], style: AppTextStyles.cardTitle),

                    const SizedBox(height: 8),

                    Text(
                      "Age Group: ${age["title"]}",
                      style: AppTextStyles.subtitle,
                    ),

                    const SizedBox(height: 20),

                    const Divider(color: AppColors.border),

                    const SizedBox(height: 14),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total Amount",
                          style: AppTextStyles.subtitle,
                        ),
                        Text(plan["price"], style: AppTextStyles.heroTitle),
                      ],
                    ),
                  ],
                ),
              ),

              const Spacer(),

              //--------------------------------------------------
              /// PAY BUTTON
              //--------------------------------------------------
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: isProcessing ? null : handlePayment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: isProcessing
                      ? const CircularProgressIndicator(color: Colors.black)
                      : Text(
                          "Pay ${plan["price"]}",
                          style: AppTextStyles.button,
                        ),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "🔒 100% Secure Payment",
                style: AppTextStyles.cardSubtitle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
