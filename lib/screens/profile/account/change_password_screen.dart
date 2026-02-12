// import 'package:evolskillsapp/screens/auth/auth_gate.dart';
import 'package:flutter/material.dart';
import 'package:evolskillsapp/themes/app_colors.dart';
import 'package:evolskillsapp/themes/text_styles.dart';
import 'package:evolskillsapp/services/auth_service.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final currentController = TextEditingController();
  final newController = TextEditingController();
  final confirmController = TextEditingController();

  bool isLoading = false;

  bool hideCurrent = true;
  bool hideNew = true;
  bool hideConfirm = true;

  //----------------------------------
  /// DISPOSE CONTROLLERS (IMPORTANT)
  //----------------------------------

  @override
  void dispose() {
    currentController.dispose();
    newController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  //----------------------------------
  /// UPDATE PASSWORD
  //----------------------------------

  Future<void> updatePassword() async {
    if (currentController.text.isEmpty ||
        newController.text.isEmpty ||
        confirmController.text.isEmpty) {
      showSnack("All fields are required");
      return;
    }

    if (newController.text.length < 8) {
      showSnack("Password must be at least 8 characters");
      return;
    }

    if (newController.text != confirmController.text) {
      showSnack("Passwords do not match");
      return;
    }

    setState(() => isLoading = true);

    final error = await AuthService.changePassword(
      currentPassword: currentController.text.trim(),
      newPassword: newController.text.trim(),
    );

    if (!mounted) return;

    setState(() => isLoading = false);

    if (error == null) {
      showSnack("Password updated successfully");
      Navigator.pop(context);
    } else {
      showSnack(error);
    }
  }

  //----------------------------------

  void showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  //----------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("Change Password", style: AppTextStyles.title),
      ),

      //----------------------------------
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// SCROLL AREA
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 10),

                      //----------------------------------
                      /// ICON
                      //----------------------------------
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.lock,
                          color: AppColors.primary,
                          size: 40,
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "Update Your Password",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        "Keep your account secure with a strong password",
                        style: TextStyle(color: Colors.grey),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 30),

                      //----------------------------------
                      /// FIELDS
                      //----------------------------------
                      passwordField(
                        "Current Password",
                        currentController,
                        hideCurrent,
                        () => setState(() => hideCurrent = !hideCurrent),
                      ),

                      const SizedBox(height: 18),

                      passwordField(
                        "New Password",
                        newController,
                        hideNew,
                        () => setState(() => hideNew = !hideNew),
                      ),

                      const SizedBox(height: 18),

                      passwordField(
                        "Confirm Password",
                        confirmController,
                        hideConfirm,
                        () => setState(() => hideConfirm = !hideConfirm),
                      ),

                      const SizedBox(height: 24),

                      //----------------------------------
                      /// REQUIREMENTS CARD
                      //----------------------------------
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Password Requirements",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              "✔ At least 8 characters",
                              style: TextStyle(color: Colors.green),
                            ),
                            Text(
                              "✔ One uppercase letter",
                              style: TextStyle(color: Colors.green),
                            ),
                            Text(
                              "✔ One number",
                              style: TextStyle(color: Colors.green),
                            ),
                            Text(
                              "✔ One special character",
                              style: TextStyle(color: Colors.green),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),

              //----------------------------------
              /// BUTTON
              //----------------------------------
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: isLoading ? null : updatePassword,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.black)
                      : const Text(
                          "Update Password",
                          style: AppTextStyles.button,
                        ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  //----------------------------------
  /// PASSWORD FIELD
  //----------------------------------

  Widget passwordField(
    String hint,
    TextEditingController controller,
    bool obscure,
    VoidCallback toggle,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(hint, style: AppTextStyles.subtitle),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: obscure,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: "Enter $hint",
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: AppColors.darkGrey,
            suffixIcon: IconButton(
              icon: Icon(
                obscure ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: toggle,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
