import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import '../../themes/app_colors.dart';
import '../../themes/text_styles.dart';

class EpcnResult extends StatefulWidget {
  final List<int> answers;

  const EpcnResult({super.key, required this.answers});

  @override
  State<EpcnResult> createState() => _EpcnResultState();
}

class _EpcnResultState extends State<EpcnResult> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    _confettiController.play();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final submissionDate = _formatDate(DateTime.now());

    return Scaffold(
      backgroundColor: AppColors.background,

      body: Stack(
        children: [
          //--------------------------------------------------
          /// MAIN CONTENT
          //--------------------------------------------------
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 30),

                  //--------------------------------------------------
                  /// SUCCESS HEADER
                  //--------------------------------------------------
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(18),
                        topRight: Radius.circular(18),
                      ),
                    ),
                    child: const Text(
                      "Assessment Completed!",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  //--------------------------------------------------
                  /// BODY CARD
                  //--------------------------------------------------
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(18),
                        bottomRight: Radius.circular(18),
                      ),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        //--------------------------------------------------
                        /// CHECK ICON
                        //--------------------------------------------------
                        const Icon(
                          Icons.check_circle,
                          size: 56,
                          color: AppColors.primary,
                        ),

                        const SizedBox(height: 16),

                        const Text(
                          "Thank you for completing the EPCN Assessment!",
                          style: AppTextStyles.title,
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "Your responses are recorded. Our team is generating your personalized report.",
                          style: AppTextStyles.subtitle,
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 20),

                        //--------------------------------------------------
                        /// WHAT HAPPENS NEXT
                        //--------------------------------------------------
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.primary.withValues(alpha: 0.25),
                            ),
                          ),
                          child: Column(
                            children: [
                              const Text(
                                "What happens next?",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),

                              const SizedBox(height: 10),

                              Row(
                                children: [
                                  const Icon(Icons.show_chart, size: 16, color: AppColors.primary),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      "Your assessment report is being generated",
                                      style: TextStyle(fontSize: 12, color: AppColors.grey),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 6),

                              Row(
                                children: [
                                  const Icon(Icons.email_outlined, size: 16, color: AppColors.primary),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      "You'll receive your report within 2-3 days",
                                      style: TextStyle(fontSize: 12, color: AppColors.grey),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        //--------------------------------------------------
                        /// SUBMISSION INFO
                        //--------------------------------------------------
                        const Text(
                          "Submission Date:",
                          style: AppTextStyles.subtitle,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          submissionDate,
                          style: AppTextStyles.cardTitle,
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "Report Status:",
                          style: AppTextStyles.subtitle,
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            "Processing",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  //--------------------------------------------------
                  /// DONE BUTTON
                  //--------------------------------------------------
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text("Go to Home", style: AppTextStyles.button),
                    ),
                  ),
                ],
              ),
            ),
          ),

          //--------------------------------------------------
          /// CONFETTI
          //--------------------------------------------------
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              numberOfParticles: 30,
              maxBlastForce: 20,
              minBlastForce: 8,
              gravity: 0.2,
              colors: const [
                AppColors.primary,
                Colors.white,
                AppColors.purple,
                AppColors.orange,
                AppColors.green,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
