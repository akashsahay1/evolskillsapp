import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';
import '../../themes/text_styles.dart';
import 'epcn_result.dart';

class EpcnTestTaking extends StatefulWidget {
  const EpcnTestTaking({super.key});

  @override
  State<EpcnTestTaking> createState() => _EpcnTestTakingState();
}

class _EpcnTestTakingState extends State<EpcnTestTaking> {
  //---------------------------------------------------
  /// STATE
  //---------------------------------------------------

  int questionIndex = 0;
  int? selectedOption;

  /// Stores answers
  List<int> answers = [];

  //---------------------------------------------------
  /// QUESTIONS (Move to API later)
  //---------------------------------------------------

  final List<Map<String, dynamic>> questions = [
    {
      "question": "You enjoy working in:",
      "options": ["Teams", "Alone", "Both", "Depends"],
    },
    {
      "question": "Which describes you best?",
      "options": ["Creative", "Logical", "Leader", "Supporter"],
    },
  ];

  //---------------------------------------------------

  void nextQuestion() {
    if (selectedOption == null) return;

    answers.add(selectedOption!);

    if (questionIndex < questions.length - 1) {
      setState(() {
        questionIndex++;
        selectedOption = null;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => EpcnResult(answers: answers)),
      );
    }
  }

  //---------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final q = questions[questionIndex];
    double progress = (questionIndex + 1) / questions.length;

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          "Question ${questionIndex + 1}/${questions.length}",
          style: AppTextStyles.title,
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //---------------------------------------------------
            /// PROGRESS BAR
            //---------------------------------------------------
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: AppColors.card,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 30),

            //---------------------------------------------------
            /// QUESTION
            //---------------------------------------------------
            Text(q["question"], style: AppTextStyles.heroTitle),

            const SizedBox(height: 24),

            //---------------------------------------------------
            /// OPTIONS
            //---------------------------------------------------
            Expanded(
              child: ListView.builder(
                itemCount: q["options"].length,
                itemBuilder: (context, index) {
                  final option = q["options"][index];
                  final isSelected = selectedOption == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedOption = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary.withValues(alpha: 0.15)
                            : AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                          width: 2,
                        ),
                      ),
                      child: Text(option, style: AppTextStyles.cardTitle),
                    ),
                  );
                },
              ),
            ),

            //---------------------------------------------------
            /// NEXT BUTTON
            //---------------------------------------------------
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: selectedOption == null ? null : nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  disabledBackgroundColor: AppColors.card,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text("Next", style: AppTextStyles.button),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
