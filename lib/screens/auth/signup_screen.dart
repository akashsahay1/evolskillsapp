import 'package:flutter/material.dart';
import '../../services/api_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final Color gold = const Color(0xFFFFD700);

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirm = true;
  bool isLoading = false;

  String gender = "Male";

  //--------------------------------
  /// DISPOSE
  //--------------------------------

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  //--------------------------------
  /// REGISTER USER
  //--------------------------------

  Future<void> registerUser() async {
    if (firstNameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Fill all required fields")));
      return;
    }

    if (passwordController.text != confirmController.text) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Passwords do not match")));
      return;
    }

    setState(() => isLoading = true);

    final res = await ApiService.signup({
      "first_name": firstNameController.text.trim(),
      "last_name": lastNameController.text.trim(),
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
      "gender": gender,
    });

    if (!mounted) return;

    setState(() => isLoading = false);

    //--------------------------------
    /// SUCCESS → GO TO LOGIN
    //--------------------------------

    if (res["status"] == 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Account created! Please login.")),
      );

      Navigator.pushNamedAndRemoveUntil(context, '/welcome', (route) => false);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(res["message"] ?? "Signup failed")),
      );
    }
  }

  //--------------------------------
  /// INPUT FIELD
  //--------------------------------

  Widget inputField({
    required String hint,
    required TextEditingController controller,
    bool obscure = false,
    bool confirm = false,
  }) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white24),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: TextField(
        controller: controller,
        cursorColor: gold,
        obscureText: obscure
            ? (confirm ? obscureConfirm : obscurePassword)
            : false,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white54),
          suffixIcon: obscure
              ? IconButton(
                  icon: Icon(
                    confirm
                        ? (obscureConfirm
                              ? Icons.visibility_off
                              : Icons.visibility)
                        : (obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility),
                    color: Colors.white70,
                  ),
                  onPressed: () {
                    setState(() {
                      confirm
                          ? obscureConfirm = !obscureConfirm
                          : obscurePassword = !obscurePassword;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }

  //--------------------------------
  /// GENDER TILE
  //--------------------------------

  Widget genderTile(String value) {
    final selected = gender == value;

    return GestureDetector(
      onTap: () => setState(() => gender = value),
      child: Container(
        margin: const EdgeInsets.only(right: 14),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: selected ? gold : Colors.white24),
          color: selected ? gold.withValues(alpha: 0.15) : Colors.transparent,
        ),
        child: Text(
          value,
          style: TextStyle(
            color: selected ? gold : Colors.white70,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  //--------------------------------
  /// UI
  //--------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              Text.rich(
                TextSpan(
                  text: "Join ",
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    TextSpan(
                      text: "EvolSkills",
                      style: TextStyle(color: gold),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              inputField(hint: "First Name", controller: firstNameController),
              const SizedBox(height: 16),

              inputField(hint: "Last Name", controller: lastNameController),
              const SizedBox(height: 16),

              inputField(hint: "Email", controller: emailController),
              const SizedBox(height: 20),

              Row(
                children: ["Male", "Female", "Other"].map(genderTile).toList(),
              ),

              const SizedBox(height: 20),

              inputField(
                hint: "Password",
                controller: passwordController,
                obscure: true,
              ),

              const SizedBox(height: 16),

              inputField(
                hint: "Confirm Password",
                controller: confirmController,
                obscure: true,
                confirm: true,
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: isLoading ? null : registerUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: gold,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.black)
                      : const Text(
                          "CREATE MY BEEID",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
