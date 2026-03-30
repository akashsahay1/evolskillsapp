import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';
import '../../themes/text_styles.dart';
import '../../services/api_service.dart';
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
  bool isLoading = true;

  /// Stores answers
  List<int> answers = [];

  List<Map<String, dynamic>> questions = [];

  //---------------------------------------------------

  @override
  void initState() {
    super.initState();
    loadQuestions();
  }

  Future<void> loadQuestions() async {
    try {
      final data = await ApiService.getPsychometricQuestions();

      if (data["status"] == 1 && data["data"] != null) {
        Map<dynamic, Map<String, dynamic>> grouped = {};

        for (var item in data["data"]) {
          var qId = item["question_id"] ?? item["id"];
          if (qId == null) continue;

          if (!grouped.containsKey(qId)) {
            grouped[qId] = {
              "question": item["question_text"] ?? "",
              "options": <String>[],
            };
          }

          (grouped[qId]!["options"] as List<String>)
              .add(item["option_text"] ?? "");
        }

        setState(() {
          questions = grouped.values.toList();
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      debugPrint("Error loading questions: $e");
      setState(() => isLoading = false);
    }
  }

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
    if (isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    if (questions.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          title: const Text("EPCN Test", style: AppTextStyles.title),
        ),
        body: const Center(
          child: Text(
            "No questions found. Please try again later.",
            style: AppTextStyles.subtitle,
          ),
        ),
      );
    }

    final q = questions[questionIndex];
    double progress = (questionIndex + 1) / questions.length;

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: const Text("Psychometric Test", style: AppTextStyles.title),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              //---------------------------------------------------
              /// QUESTION COUNTER
              //---------------------------------------------------
              Text(
                "Question ${questionIndex + 1} of ${questions.length}",
                style: AppTextStyles.subtitle,
              ),

              const SizedBox(height: 10),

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
              /// QUESTION CARD
              //---------------------------------------------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  q["question"],
                  style: AppTextStyles.heroTitle,
                ),
              ),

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

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
