import 'package:flutter/material.dart';
import 'package:evolskillsapp/themes/app_colors.dart';
import 'package:evolskillsapp/themes/text_styles.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  //----------------------------------
  /// Controllers
  //----------------------------------

  final name = TextEditingController(text: "Akash Kumar");
  final email = TextEditingController(text: "akash.kumar@email.com");
  final phone = TextEditingController(text: "+91 99730 06662");
  final location = TextEditingController(text: "Ranchi, Jharkhand");
  final dob = TextEditingController(text: "15 / 06 / 1995");

  String gender = "Male";

  //----------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      //----------------------------------
      /// SAVE BUTTON (Sticky Bottom)
      //----------------------------------
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 58,
          child: ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Profile Updated Successfully")),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text("Save Changes", style: AppTextStyles.button),
          ),
        ),
      ),

      //----------------------------------
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("Edit Profile", style: AppTextStyles.title),
      ),

      //----------------------------------
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 100),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                //----------------------------------
                /// PROFILE PHOTO
                //----------------------------------
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      height: 120,
                      width: 120,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Colors.amber, Colors.orange],
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          "AK",
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),

                    //----------------------------------
                    /// CAMERA BUTTON
                    //----------------------------------
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black, width: 2),
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        size: 18,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                const Text(
                  "Change Photo",
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                //----------------------------------
                /// FORM FIELDS
                //----------------------------------
                _input("Full Name", name),
                _input("Email", email),
                _input("Phone Number", phone),

                //----------------------------------
                /// DATE
                //----------------------------------
                _dateField(),

                //----------------------------------
                /// GENDER
                //----------------------------------
                _genderDropdown(),

                //----------------------------------
                _input("Location", location),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //===================================================
  /// INPUT FIELD
  //===================================================

  Widget _input(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.cardSubtitle),

        const SizedBox(height: 6),

        TextFormField(
          controller: controller,
          style: const TextStyle(color: Colors.white),

          validator: (value) => value!.isEmpty ? "Required field" : null,

          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.darkGrey,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 18,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        const SizedBox(height: 18),
      ],
    );
  }

  //===================================================
  /// DATE PICKER
  //===================================================

  Widget _dateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Date of Birth", style: AppTextStyles.cardSubtitle),

        const SizedBox(height: 6),

        TextFormField(
          controller: dob,
          readOnly: true,
          style: const TextStyle(color: Colors.white),

          onTap: () async {
            DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime(1995),
              firstDate: DateTime(1970),
              lastDate: DateTime.now(),
            );

            if (picked != null) {
              dob.text = "${picked.day} / ${picked.month} / ${picked.year}";
              setState(() {});
            }
          },

          decoration: InputDecoration(
            suffixIcon: const Icon(Icons.calendar_today, color: Colors.grey),

            filled: true,
            fillColor: AppColors.darkGrey,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 18,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        const SizedBox(height: 18),
      ],
    );
  }

  //===================================================
  /// GENDER
  //===================================================

  Widget _genderDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Gender", style: AppTextStyles.cardSubtitle),

        const SizedBox(height: 6),

        DropdownButtonFormField(
          initialValue: gender,
          dropdownColor: AppColors.card,
          style: const TextStyle(color: Colors.white),

          items: [
            "Male",
            "Female",
            "Other",
          ].map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),

          onChanged: (val) {
            setState(() => gender = val.toString());
          },

          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.darkGrey,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        const SizedBox(height: 18),
      ],
    );
  }
}
