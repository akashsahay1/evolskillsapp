import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';
import '../../themes/text_styles.dart';
import '../epcn/epcn_test.dart';
import 'package:file_picker/file_picker.dart';

class JobDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> job;

  const JobDetailsScreen({super.key, required this.job});

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  //--------------------------------
  /// FILE STATE
  //--------------------------------

  String? resumeName;
  PlatformFile? pickedFile;

  //--------------------------------
  /// PICK RESUME
  //--------------------------------

  Future<void> pickResume() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowedExtensions: ['pdf', 'doc', 'docx'],
      type: FileType.custom,
    );

    if (result != null) {
      setState(() {
        pickedFile = result.files.first;
        resumeName = pickedFile!.name;
      });
    }
  }

  //--------------------------------
  /// SUBMIT APPLICATION
  //--------------------------------

  void submitApplication() {
    if (pickedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please upload your resume")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Application Submitted Successfully 🚀")),
    );
  }

  //--------------------------------

  @override
  Widget build(BuildContext context) {
    final job = widget.job;

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //--------------------------------
            /// HEADER
            //--------------------------------
            Text(job["title"], style: AppTextStyles.greetingName),
            const SizedBox(height: 6),
            Text("Jobs • ${job["title"]}", style: AppTextStyles.cardSubtitle),

            const SizedBox(height: 20),

            //--------------------------------
            /// APPLY SECTION (ONLY PART I CHANGED)
            //--------------------------------
            _sectionCard(
              title: "Apply for this Job",
              child: Column(
                children: [
                  //--------------------------------
                  /// EPCN CTA
                  //--------------------------------
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.darkGrey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Complete your EPCN assessment first to increase your match score.",
                          style: AppTextStyles.cardSubtitle,
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 12),

                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const EpcnScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                            ),
                            child: const Text(
                              "Take EPCN Test",
                              style: AppTextStyles.button,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  //--------------------------------
                  /// COVER LETTER
                  //--------------------------------
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Cover Letter (Optional)",
                      style: AppTextStyles.cardTitle,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    maxLines: 4,
                    style: const TextStyle(color: AppColors.white),
                    decoration: InputDecoration(
                      hintText: "Tell us why you're interested...",
                      hintStyle: const TextStyle(color: AppColors.grey),
                      filled: true,
                      fillColor: AppColors.darkGrey,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  //--------------------------------
                  /// ⭐ RESUME PICKER (NEW)
                  //--------------------------------
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Resume *", style: AppTextStyles.cardTitle),
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.darkGrey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        ElevatedButton(
                          onPressed: pickResume,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                          ),
                          child: const Text(
                            "Browse",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            resumeName ?? "No file selected",
                            style: AppTextStyles.cardSubtitle,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  //--------------------------------
                  /// SUBMIT BUTTON
                  //--------------------------------
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: submitApplication,
                      icon: const Icon(Icons.send, color: Colors.black),
                      label: const Text(
                        "Submit Application",
                        style: AppTextStyles.button,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //------------------------------------------------

  Widget _sectionCard({required String title, required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(padding: const EdgeInsets.all(16), child: child),
        ],
      ),
    );
  }
}
