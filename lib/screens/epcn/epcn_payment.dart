import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../themes/app_colors.dart';
import '../../themes/text_styles.dart';
import '../../services/api_service.dart';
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

class _EpcnPaymentScreenState extends State<EpcnPaymentScreen>
    with WidgetsBindingObserver {
  bool isProcessing = false;
  bool isCheckingStatus = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// When user returns from PhonePe browser, check payment status
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && isCheckingStatus) {
      _verifyPayment();
    }
  }

  //-----------------------------------------

  Future<void> handlePayment() async {
    setState(() {
      isProcessing = true;
      errorMessage = null;
    });

    final result = await ApiService.initiatePayment();

    if (!mounted) return;

    if (result['status'] != 1) {
      setState(() {
        isProcessing = false;
        errorMessage = result['message'] ?? 'Payment failed';
      });
      return;
    }

    // Already paid or test mode completed
    if (result['already_paid'] == true || result['payment_completed'] == true) {
      setState(() => isProcessing = false);
      _goToTest();
      return;
    }

    // Live mode: open PhonePe in browser
    final redirectUrl = result['redirect_url'];
    if (redirectUrl != null) {
      setState(() => isCheckingStatus = true);

      final uri = Uri.parse(redirectUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        setState(() {
          isProcessing = false;
          isCheckingStatus = false;
          errorMessage = 'Could not open payment gateway';
        });
      }
    } else {
      setState(() {
        isProcessing = false;
        errorMessage = result['message'] ?? 'Something went wrong';
      });
    }
  }

  Future<void> _verifyPayment() async {
    setState(() {
      isProcessing = true;
      isCheckingStatus = false;
    });

    final result = await ApiService.checkPaymentStatus();

    if (!mounted) return;

    if (result['status'] == 1 && result['has_tracker'] == true) {
      setState(() => isProcessing = false);
      _goToTest();
    } else {
      setState(() {
        isProcessing = false;
        errorMessage = 'Payment not completed. Please try again.';
      });
    }
  }

  void _goToTest() {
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
                        Text(
                          plan["price"],
                          style: AppTextStyles.heroTitle.copyWith(color: AppColors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              if (errorMessage != null) ...[
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                  ),
                  child: Text(
                    errorMessage!,
                    style: const TextStyle(color: Colors.red, fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],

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
                "Powered by PhonePe | 100% Secure",
                style: AppTextStyles.cardSubtitle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
