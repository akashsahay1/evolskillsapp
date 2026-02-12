import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';
import '../../themes/text_styles.dart';
import 'job_details_screen.dart';

class BrowseJobsScreen extends StatefulWidget {
  const BrowseJobsScreen({super.key});

  @override
  State<BrowseJobsScreen> createState() => _BrowseJobsScreenState();
}

class _BrowseJobsScreenState extends State<BrowseJobsScreen> {
  String jobType = "All Types";
  String jobMode = "All Modes";
  String experience = "Experience";

  //-------------------------------------

  final List<Map<String, dynamic>> jobs = [
    {
      "title": "Finance Associate",
      "company": "APS Minings",
      "location": "Hyderabad",
      "type": "Full time",
      "mode": "Onsite",
      "experience": "1-2 yrs",
      "salary": "₹ 40,000 – 50,000 / month",
    },
    {
      "title": "Flutter Developer",
      "company": "TechNova",
      "location": "Bangalore",
      "type": "Full time",
      "mode": "Hybrid",
      "experience": "0-1 yrs",
      "salary": "₹ 30,000 – 45,000 / month",
    },
  ];

  //-------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            /// HEADER
            Text("Browse Jobs", style: AppTextStyles.greetingName),

            const SizedBox(height: 20),

            //-------------------------------------
            /// SEARCH CARD
            //-------------------------------------
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  /// SEARCH FIELD
                  TextField(
                    style: const TextStyle(color: AppColors.white),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(
                        Icons.search,
                        color: AppColors.grey,
                      ),
                      hintText: "Job title, company or keyword",
                      hintStyle: const TextStyle(color: AppColors.grey),
                      filled: true,
                      fillColor: AppColors.darkGrey,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// ROW 1
                  Row(
                    children: [
                      Expanded(
                        child: _selector(
                          value: jobType,
                          options: const [
                            "All Types",
                            "Full Time",
                            "Part Time",
                            "Contract",
                            "Internship",
                            "Freelance",
                          ],
                          onSelected: (v) => setState(() => jobType = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _selector(
                          value: jobMode,
                          options: const [
                            "All Modes",
                            "Onsite",
                            "Remote",
                            "Hybrid",
                          ],
                          onSelected: (v) => setState(() => jobMode = v),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  /// ROW 2
                  Row(
                    children: [
                      Expanded(
                        child: _selector(
                          value: experience,
                          options: const [
                            "Experience",
                            "0-1 years",
                            "1-3 years",
                            "3-5 years",
                            "5+ years",
                          ],
                          onSelected: (v) => setState(() => experience = v),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 55,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text(
                              "Search",
                              style: AppTextStyles.button,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// JOB LIST
            ...jobs.map((job) => _jobCard(job)),
          ],
        ),
      ),
    );
  }

  //-------------------------------------
  /// ⭐ ZERO OVERFLOW SELECTOR
  //-------------------------------------

  Widget _selector({
    required String value,
    required List<String> options,
    required Function(String) onSelected,
  }) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true, // ⭐ prevents height issues
          backgroundColor: AppColors.card,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          builder: (_) {
            return SafeArea(
              child: ListView(
                shrinkWrap: true,
                children: options.map((option) {
                  return ListTile(
                    title: Text(option, style: AppTextStyles.cardTitle),
                    onTap: () {
                      Navigator.pop(context);
                      onSelected(option);
                    },
                  );
                }).toList(),
              ),
            );
          },
        );
      },
      child: Container(
        height: 55,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: AppColors.darkGrey,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                value,
                style: AppTextStyles.cardSubtitle,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, color: AppColors.grey),
          ],
        ),
      ),
    );
  }

  //-------------------------------------
  /// JOB CARD
  //-------------------------------------

  Widget _jobCard(Map<String, dynamic> job) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(job["title"], style: AppTextStyles.cardTitle),
          const SizedBox(height: 4),
          Text(job["company"], style: AppTextStyles.subtitle),
          const SizedBox(height: 10),

          Wrap(
            spacing: 10,
            runSpacing: 6,
            children: [
              _info(job["type"]),
              _info(job["mode"]),
              _info(job["location"]),
              _info(job["experience"]),
            ],
          ),

          const SizedBox(height: 10),

          Text(job["salary"], style: AppTextStyles.statValue),

          const SizedBox(height: 12),

          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => JobDetailsScreen(job: job)),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 255, 213, 0),
              ),
              child: const Text("View & Apply", style: AppTextStyles.button),
            ),
          ),
        ],
      ),
    );
  }

  Widget _info(String text) {
    return Text(text, style: AppTextStyles.cardSubtitle);
  }
}
