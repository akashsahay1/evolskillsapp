import 'package:flutter/material.dart';
import 'package:evolskillsapp/themes/app_colors.dart';
import 'package:evolskillsapp/themes/text_styles.dart';
import 'package:evolskillsapp/services/api_service.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final dob = TextEditingController();
  final location = TextEditingController();

  String gender = "Male";
  String salutation = "Mr.";
  bool isLoading = true;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    firstName.dispose();
    lastName.dispose();
    email.dispose();
    phone.dispose();
    dob.dispose();
    location.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final result = await ApiService.getUserProfile();
    if (!mounted) return;

    if (result['status'] == 1 && result['user'] != null) {
      final user = result['user'];
      setState(() {
        firstName.text = user['first_name'] ?? '';
        lastName.text = user['last_name'] ?? '';
        email.text = user['user_email'] ?? '';
        phone.text = user['user_phone'] ?? '';
        gender = user['user_gender'] ?? 'Male';
        salutation = user['salution'] ?? 'Mr.';
        dob.text = user['user_dob'] ?? '';

        final parts = <String>[];
        if (user['user_city'] != null && user['user_city'] != '') parts.add(user['user_city']);
        if (user['user_state'] != null && user['user_state'] != '') parts.add(user['user_state']);
        location.text = parts.join(', ');

        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isSaving = true);

    final locationParts = location.text.split(',').map((s) => s.trim()).toList();

    final result = await ApiService.updateUserProfile({
      'first_name': firstName.text.trim(),
      'last_name': lastName.text.trim(),
      'user_email': email.text.trim(),
      'user_phone': phone.text.trim(),
      'user_gender': gender,
      'user_dob': dob.text.trim(),
      'user_city': locationParts.isNotEmpty ? locationParts[0] : '',
      'user_state': locationParts.length > 1 ? locationParts[1] : '',
    });

    if (!mounted) return;
    setState(() => isSaving = false);

    if (result['status'] == 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile Updated Successfully")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'] ?? "Update failed")),
      );
    }
  }

  void _showDateBottomSheet() {
    DateTime initial = DateTime(2000);
    if (dob.text.isNotEmpty) {
      try {
        initial = DateTime.parse(dob.text);
      } catch (_) {}
    }

    showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1970),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primary,
              onPrimary: Colors.black,
              surface: AppColors.card,
              onSurface: Colors.white,
            ),
            dialogTheme: DialogThemeData(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
          child: Transform.scale(
            scale: 0.75,
            child: child!,
          ),
        );
      },
    ).then((picked) {
      if (picked != null) {
        dob.text = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          title: const Text("Edit Profile", style: AppTextStyles.title),
        ),
        body: const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    final initials = "${firstName.text.isNotEmpty ? firstName.text[0] : ''}${lastName.text.isNotEmpty ? lastName.text[0] : ''}".toUpperCase();

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("Edit Profile", style: AppTextStyles.title),
      ),

      body: Column(
        children: [
          //----------------------------------
          /// SCROLLABLE FORM
          //----------------------------------
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    //----------------------------------
                    /// AVATAR
                    //----------------------------------
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          height: 90,
                          width: 90,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                AppColors.primary,
                                AppColors.primary.withValues(alpha: 0.7),
                              ],
                            ),
                          ),
                          child: Center(
                            child: Text(
                              initials,
                              style: const TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.primary, width: 2),
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            size: 14,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    //----------------------------------
                    /// PERSONAL INFO SECTION
                    //----------------------------------
                    _sectionLabel("PERSONAL INFORMATION"),
                    const SizedBox(height: 14),

                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: _field("First Name", firstName, Icons.person_outline)),
                              const SizedBox(width: 12),
                              Expanded(child: _field("Last Name", lastName, Icons.person_outline)),
                            ],
                          ),
                          _field("Email", email, Icons.email_outlined),
                          _field("Phone", phone, Icons.phone_outlined),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    //----------------------------------
                    /// ADDITIONAL DETAILS SECTION
                    //----------------------------------
                    _sectionLabel("ADDITIONAL DETAILS"),
                    const SizedBox(height: 14),

                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: [
                          _dateField(),
                          _genderDropdown(),
                          _field("Location", location, Icons.location_on_outlined, isLast: true),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),

          //----------------------------------
          /// SAVE BUTTON (Fixed at bottom)
          //----------------------------------
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            decoration: const BoxDecoration(
              color: AppColors.background,
              border: Border(top: BorderSide(color: AppColors.border, width: 1)),
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: isSaving ? null : _saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    disabledBackgroundColor: AppColors.card,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: isSaving
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            color: Colors.black,
                            strokeWidth: 2.5,
                          ),
                        )
                      : const Text("Save Changes", style: AppTextStyles.button),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  //===================================================
  /// SECTION LABEL
  //===================================================

  Widget _sectionLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  //===================================================
  /// INPUT FIELD
  //===================================================

  Widget _field(
    String label,
    TextEditingController controller,
    IconData icon, {
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        validator: (value) => value!.isEmpty ? "Required" : null,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: AppColors.grey, fontSize: 13),
          prefixIcon: Icon(icon, color: AppColors.grey, size: 20),
          filled: true,
          fillColor: AppColors.darkGrey,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.redAccent, width: 1),
          ),
        ),
      ),
    );
  }

  //===================================================
  /// DATE PICKER
  //===================================================

  Widget _dateField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: dob,
        readOnly: true,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        onTap: () => _showDateBottomSheet(),
        decoration: InputDecoration(
          labelText: "Date of Birth",
          labelStyle: const TextStyle(color: AppColors.grey, fontSize: 13),
          prefixIcon: const Icon(Icons.calendar_today, color: AppColors.grey, size: 20),
          filled: true,
          fillColor: AppColors.darkGrey,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
      ),
    );
  }

  //===================================================
  /// GENDER DROPDOWN
  //===================================================

  Widget _genderDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        initialValue: gender,
        dropdownColor: AppColors.card,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.grey),
        items: ["Male", "Female", "Other"]
            .map((g) => DropdownMenuItem(value: g, child: Text(g)))
            .toList(),
        onChanged: (val) {
          setState(() => gender = val.toString());
        },
        decoration: InputDecoration(
          labelText: "Gender",
          labelStyle: const TextStyle(color: AppColors.grey, fontSize: 13),
          prefixIcon: const Icon(Icons.wc, color: AppColors.grey, size: 20),
          filled: true,
          fillColor: AppColors.darkGrey,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
      ),
    );
  }
}
